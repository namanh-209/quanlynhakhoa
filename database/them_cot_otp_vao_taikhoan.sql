-- Thêm OTP trực tiếp vào bảng taikhoan giống project mẫu
-- Project mẫu lưu OTP trên bảng nguoi_dung bằng các cột ma_otp, thoi_gian_het_han_otp, otp_da_xac_thuc.
-- Vì database nha khoa tách email ở benhnhan/nhanvien và mật khẩu ở taikhoan,
-- nên mình thêm 3 cột OTP vào bảng taikhoan.

ALTER TABLE taikhoan
ADD COLUMN MaOTP VARCHAR(10) NULL AFTER TrangThai,
ADD COLUMN ThoiGianHetHanOTP DATETIME NULL AFTER MaOTP,
ADD COLUMN OTPDaXacThuc TINYINT(1) DEFAULT 0 AFTER ThoiGianHetHanOTP;
