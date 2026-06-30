const express = require('express');
const router = express.Router();
const db = require('../CSDL');
const nodemailer = require('nodemailer');
require('dotenv').config();

const OTP_TTL_MS = 5 * 60 * 1000; // OTP sống 5 phút
const OTP_RESEND_COOLDOWN_MS = 60 * 1000; // gửi lại sau 60 giây

const transporter = nodemailer.createTransport({
    service: 'gmail',
    auth: {
        user: process.env.EMAIL_USER,
        pass: process.env.EMAIL_PASS
    }
});

function taoOTP() {
    return Math.floor(100000 + Math.random() * 900000).toString();
}

function timTaiKhoanTheoEmailHoacSDT(TenDangNhap, callback) {
    db.query(
        `SELECT 
            tk.MaTaiKhoan,
            tk.MaVaiTro,
            tk.MatKhau,
            tk.TrangThai,
            tk.MaOTP,
            tk.ThoiGianHetHanOTP,
            tk.OTPDaXacThuc,
            bn.MaBenhNhan,
            bn.HoTen AS HoTenBenhNhan,
            bn.Email AS EmailBenhNhan,
            bn.SDT AS SDTBenhNhan,
            nv.MaNhanVien,
            nv.HoTen AS HoTenNhanVien,
            nv.Email AS EmailNhanVien,
            nv.SDT AS SDTNhanVien
         FROM taikhoan tk
         LEFT JOIN benhnhan bn ON tk.MaTaiKhoan = bn.MaTaiKhoan
         LEFT JOIN nhanvien nv ON tk.MaTaiKhoan = nv.MaTaiKhoan
         WHERE bn.Email = ? 
            OR bn.SDT = ?
            OR nv.Email = ?
            OR nv.SDT = ?
         LIMIT 1`,
        [TenDangNhap, TenDangNhap, TenDangNhap, TenDangNhap],
        callback
    );
}

//Đăng ký
router.post('/dang-ky',(req,res)=>{
    const {
        MatKhau,
        HoTen,
        Email,
        SDT
    } = req.body;

    if (!MatKhau || !HoTen || !Email || !SDT) {
        return res.status(400).json({
            message: 'Vui lòng nhập đầy đủ thông tin'
        });
    }

    db.query(
        `SELECT MaBenhNhan FROM benhnhan WHERE Email = ? OR SDT = ?`,
        [Email, SDT],
        (errCheck, resultCheck) => {
            if (errCheck) {
                console.error('Lỗi kiểm tra email/sdt:', errCheck);
                return res.status(500).json(errCheck);
            }

            if (resultCheck.length > 0) {
                return res.status(400).json({
                    message: 'Email hoặc số điện thoại đã tồn tại'
                });
            }

            db.query(
                `INSERT INTO taikhoan
                (MaVaiTro, MatKhau, TrangThai)
                VALUES(1, ?, 'HoatDong')`,
                [MatKhau],
                (err,result)=>{

                    if(err) {
                        console.error('Lỗi đăng ký tài khoản:', err);
                        return res.status(500).json(err);
                    }

                    const maTK = result.insertId;

                    db.query(
                        `INSERT INTO benhnhan
                        (MaTaiKhoan, HoTen, Email, SDT)
                        VALUES(?,?,?,?)`,
                        [maTK, HoTen, Email, SDT],
                        (err2) => {
                            if (err2) {
                                console.error('Lỗi thêm bệnh nhân:', err2);
                                return res.status(500).json(err2);
                            }

                            res.json({
                                message:'Đăng ký thành công'
                            });
                        }
                    );
                }
            );
        }
    );
});

//Đăng nhập
router.post('/dang-nhap',(req,res)=>{
    db.query(
        `SELECT tk.*, bn.MaBenhNhan, bn.HoTen, bn.Email, bn.SDT, bn.NgaySinh, bn.GioiTinh, bn.DiaChi
         FROM taikhoan tk
         LEFT JOIN benhnhan bn ON tk.MaTaiKhoan = bn.MaTaiKhoan
         WHERE (bn.Email=? OR bn.SDT=?)
         AND tk.MatKhau=?`,
        [
            req.body.TenDangNhap,
            req.body.TenDangNhap,
            req.body.MatKhau
        ],
        (err,result)=>{
            if (err) {
                console.error('Lỗi truy vấn đăng nhập:', err);
                return res.status(500).json(err);
            }
            res.json(result);
        }
    );
});

//Quên mk - Gửi OTP về Gmail thật
//Làm giống code mẫu: lưu OTP trực tiếp vào bảng taikhoan, không tạo bảng OTP riêng
router.post('/quen-mat-khau', (req, res) => {
    const { Email } = req.body;

    if (!Email) {
        return res.status(400).json({
            message: 'Vui lòng cung cấp email'
        });
    }

    timTaiKhoanTheoEmailHoacSDT(Email, (err, result) => {
        if (err) {
            console.error('Lỗi tìm email:', err);
            return res.status(500).json(err);
        }

        if (result.length === 0) {
            return res.status(404).json({
                message: 'Email không tồn tại trong hệ thống'
            });
        }

        const taiKhoan = result[0];
        const emailNhan = taiKhoan.EmailBenhNhan || taiKhoan.EmailNhanVien;

        if (!emailNhan) {
            return res.status(400).json({
                message: 'Tài khoản này chưa có email'
            });
        }

        // Chống bấm gửi OTP liên tục giống mẫu
        if (taiKhoan.MaOTP && taiKhoan.ThoiGianHetHanOTP && taiKhoan.OTPDaXacThuc !== 1) {
            const hetHanLuc = new Date(taiKhoan.ThoiGianHetHanOTP).getTime();
            const hienTai = Date.now();
            const conLai = hetHanLuc - hienTai;
            const daTroiQua = OTP_TTL_MS - conLai;

            if (conLai > 0 && daTroiQua < OTP_RESEND_COOLDOWN_MS) {
                const giayCho = Math.ceil((OTP_RESEND_COOLDOWN_MS - daTroiQua) / 1000);
                return res.status(400).json({
                    message: `Vui lòng chờ ${giayCho} giây rồi gửi lại OTP`
                });
            }
        }

        const otp = taoOTP();
        const thoiGianHetHan = new Date(Date.now() + OTP_TTL_MS);

        db.query(
            `UPDATE taikhoan
             SET 
                MaOTP = ?,
                ThoiGianHetHanOTP = ?,
                OTPDaXacThuc = 0
             WHERE MaTaiKhoan = ?`,
            [otp, thoiGianHetHan, taiKhoan.MaTaiKhoan],
            (errUpdate) => {
                if (errUpdate) {
                    console.error('Lỗi lưu OTP:', errUpdate);
                    return res.status(500).json(errUpdate);
                }

                const mailOptions = {
                    from: process.env.EMAIL_USER,
                    to: emailNhan,
                    subject: '[DentalCare] Mã xác thực OTP đặt lại mật khẩu',
                    html: `
                        <div style="font-family: Arial, sans-serif;">
                            <h2>Mã OTP đặt lại mật khẩu</h2>
                            <p>Mã OTP của bạn là:</p>
                            <h1 style="letter-spacing: 5px;">${otp}</h1>
                            <p>OTP có hiệu lực trong <b>5 phút</b>.</p>
                            <p>Vui lòng không chia sẻ mã này cho bất kỳ ai.</p>
                        </div>
                    `
                };

                transporter.sendMail(mailOptions, (error) => {
                    if (error) {
                        console.error('Lỗi gửi email:', error);
                        return res.status(500).json({
                            message: 'Không thể gửi email OTP',
                            error: error.message
                        });
                    }

                    res.json({
                        message: 'Mã OTP đã được gửi về Gmail của bạn.'
                    });
                });
            }
        );
    });
});

//Xác thực OTP
//Làm giống mẫu: kiểm tra MaOTP + ThoiGianHetHanOTP > NOW(), đúng thì set OTPDaXacThuc = 1
router.post('/xac-thuc-otp', (req, res) => {
    const { Email, OTP } = req.body;

    if (!Email || !OTP) {
        return res.status(400).json({
            message: 'Vui lòng nhập email và OTP'
        });
    }

    db.query(
        `SELECT tk.MaTaiKhoan
         FROM taikhoan tk
         LEFT JOIN benhnhan bn ON tk.MaTaiKhoan = bn.MaTaiKhoan
         LEFT JOIN nhanvien nv ON tk.MaTaiKhoan = nv.MaTaiKhoan
         WHERE (bn.Email = ? OR nv.Email = ?)
           AND tk.MaOTP = ?
           AND tk.ThoiGianHetHanOTP > NOW()
         LIMIT 1`,
        [Email, Email, OTP],
        (err, result) => {
            if (err) {
                console.error('Lỗi xác thực OTP:', err);
                return res.status(500).json(err);
            }

            if (result.length === 0) {
                return res.status(400).json({
                    success: false,
                    message: 'OTP không chính xác hoặc đã hết hạn'
                });
            }

            const maTaiKhoan = result[0].MaTaiKhoan;

            db.query(
                `UPDATE taikhoan
                 SET OTPDaXacThuc = 1
                 WHERE MaTaiKhoan = ?`,
                [maTaiKhoan],
                (errUpdate) => {
                    if (errUpdate) {
                        console.error('Lỗi đánh dấu OTP:', errUpdate);
                        return res.status(500).json(errUpdate);
                    }

                    res.json({
                        success: true,
                        message: 'Xác thực OTP thành công'
                    });
                }
            );
        }
    );
});

//Đặt lại mật khẩu
//Muốn đổi mật khẩu thì OTPDaXacThuc phải = 1
router.put('/dat-lai-mat-khau',(req,res)=>{
    const { Email, TenDangNhap, MatKhauMoi, XacNhanMatKhau } = req.body;
    const taiKhoanNhap = Email || TenDangNhap;

    if (!taiKhoanNhap || !MatKhauMoi) {
        return res.status(400).json({
            message: 'Vui lòng nhập email và mật khẩu mới'
        });
    }

    if (XacNhanMatKhau && MatKhauMoi !== XacNhanMatKhau) {
        return res.status(400).json({
            message: 'Mật khẩu xác nhận không khớp'
        });
    }

    db.query(
        `UPDATE taikhoan tk
         LEFT JOIN benhnhan bn ON tk.MaTaiKhoan = bn.MaTaiKhoan
         LEFT JOIN nhanvien nv ON tk.MaTaiKhoan = nv.MaTaiKhoan
         SET 
            tk.MatKhau = ?,
            tk.MaOTP = NULL,
            tk.ThoiGianHetHanOTP = NULL,
            tk.OTPDaXacThuc = 0
         WHERE (bn.Email = ? OR bn.SDT = ? OR nv.Email = ? OR nv.SDT = ?)
           AND tk.OTPDaXacThuc = 1`,
        [
            MatKhauMoi,
            taiKhoanNhap,
            taiKhoanNhap,
            taiKhoanNhap,
            taiKhoanNhap
        ],
        (err,result)=>{
            if (err) {
                console.error('Lỗi đặt lại mật khẩu:', err);
                return res.status(500).json(err);
            }

            if (result.affectedRows === 0) {
                return res.status(400).json({
                    message: 'Bạn chưa xác thực OTP hoặc tài khoản không tồn tại'
                });
            }

            res.json({
                message:'Đổi mật khẩu thành công'
            });
        }
    );
});

//Đổi mật khẩu (Đăng nhập rồi)
router.put('/doi-mat-khau', (req, res) => {
    const { MaTaiKhoan, MatKhauCu, MatKhauMoi } = req.body;

    if (!MaTaiKhoan || !MatKhauCu || !MatKhauMoi) {
        return res.status(400).json({ message: 'Thiếu thông tin yêu cầu đổi mật khẩu' });
    }

    db.query(
        `SELECT MatKhau FROM taikhoan WHERE MaTaiKhoan = ?`,
        [MaTaiKhoan],
        (err, result) => {
            if (err) {
                console.error('Lỗi kiểm tra mật khẩu cũ:', err);
                return res.status(500).json(err);
            }

            if (result.length === 0) {
                return res.status(404).json({ message: 'Tài khoản không tồn tại' });
            }

            if (result[0].MatKhau !== MatKhauCu) {
                return res.status(400).json({ message: 'Mật khẩu cũ không chính xác' });
            }

            db.query(
                `UPDATE taikhoan SET MatKhau = ? WHERE MaTaiKhoan = ?`,
                [MatKhauMoi, MaTaiKhoan],
                (err2) => {
                    if (err2) {
                        console.error('Lỗi cập nhật mật khẩu mới:', err2);
                        return res.status(500).json(err2);
                    }
                    res.json({ message: 'Đổi mật khẩu thành công' });
                }
            );
        }
    );
});

module.exports = router;
