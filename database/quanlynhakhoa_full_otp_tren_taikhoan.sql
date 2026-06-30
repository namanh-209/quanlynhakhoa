-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 28, 2026 at 07:53 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `quanlynhakhoa`
--

-- --------------------------------------------------------

--
-- Table structure for table `benhan`
--

CREATE TABLE `benhan` (
  `MaBenhAn` int(11) NOT NULL,
  `MaBenhNhan` int(11) DEFAULT NULL,
  `MaBacSi` int(11) DEFAULT NULL,
  `MaPhieuTiepNhan` int(11) DEFAULT NULL,
  `NgayKham` datetime DEFAULT NULL,
  `TrieuChung` text DEFAULT NULL,
  `ChanDoan` text DEFAULT NULL,
  `HuongDieuTri` text DEFAULT NULL,
  `GhiChu` text DEFAULT NULL,
  `TrangThaiBenhAn` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `benhan`
--

INSERT INTO `benhan` (`MaBenhAn`, `MaBenhNhan`, `MaBacSi`, `MaPhieuTiepNhan`, `NgayKham`, `TrieuChung`, `ChanDoan`, `HuongDieuTri`, `GhiChu`, `TrangThaiBenhAn`) VALUES
(1, 1, 1, 1, '2026-06-09 09:42:59', 'Dau rang so 36', 'Sau rang', 'Tram rang', 'Tai kham 7 ngay', 'DangDieuTri'),
(2, 2, 1, 2, '2026-06-09 09:42:59', 'Dau loi', 'Viem loi', 'Ve sinh rang mieng', 'Tai kham 1 thang', 'DangDieuTri');

-- --------------------------------------------------------

--
-- Table structure for table `benhnhan`
--

CREATE TABLE `benhnhan` (
  `MaBenhNhan` int(11) NOT NULL,
  `MaTaiKhoan` int(11) DEFAULT NULL,
  `HoTen` varchar(100) DEFAULT NULL,
  `NgaySinh` date DEFAULT NULL,
  `GioiTinh` varchar(10) DEFAULT NULL,
  `SDT` varchar(15) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `DiaChi` text DEFAULT NULL,
  `NgheNghiep` varchar(100) DEFAULT NULL,
  `TienSuBenh` text DEFAULT NULL,
  `DiUngThuoc` text DEFAULT NULL,
  `NgayTaoHoSo` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `benhnhan`
--

INSERT INTO `benhnhan` (`MaBenhNhan`, `MaTaiKhoan`, `HoTen`, `NgaySinh`, `GioiTinh`, `SDT`, `Email`, `DiaChi`, `NgheNghiep`, `TienSuBenh`, `DiUngThuoc`, `NgayTaoHoSo`) VALUES
(1, 4, 'Le Van A', '2000-03-15', 'Nam', '0911111111', 'a@gmail.com', 'TP.HCM', 'Sinh Vien', 'Khong', 'Khong', '2026-06-09 09:42:59'),
(2, 5, 'Pham Thi B', '1999-07-10', 'Nu', '0922222222', 'b@gmail.com', 'TP.HCM', 'Nhan Vien', 'Viem Loi', 'Penicillin', '2026-06-09 09:42:59'),
(3, 6, 'Bui Thi Ngoc Nhu', NULL, NULL, '0339894771', 'ngocnhu@gmail.com', NULL, NULL, NULL, NULL, '2026-06-23 20:32:43'),
(4, 7, 'Phan Ngoc Anh Nghi', NULL, NULL, '0339', '123', NULL, NULL, NULL, NULL, '2026-06-24 12:18:19'),
(5, 8, 'Phan Ngoc Anh Nghi', NULL, NULL, '0123456789', 'anhnghi@gmail.com', NULL, NULL, NULL, NULL, '2026-06-24 12:22:26'),
(6, 9, 'Tran Nam Anh', NULL, NULL, '0933333333', 'anh@gmail.co', NULL, NULL, NULL, NULL, '2026-06-24 21:58:22'),
(7, 10, 'Nguyen Van Thuy', NULL, NULL, '0944444444', 'namanhbelike@gmail.com', NULL, NULL, NULL, NULL, '2026-06-29 00:07:35');

-- --------------------------------------------------------

--
-- Table structure for table `chitiet_dichvu`
--

CREATE TABLE `chitiet_dichvu` (
  `MaChiTietDV` int(11) NOT NULL,
  `MaBenhAn` int(11) DEFAULT NULL,
  `MaDichVu` int(11) DEFAULT NULL,
  `MaRang` int(11) DEFAULT NULL,
  `SoLuong` int(11) DEFAULT NULL,
  `DonGia` decimal(18,2) DEFAULT NULL,
  `ThanhTien` decimal(18,2) DEFAULT NULL,
  `GhiChu` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chitiet_dichvu`
--

INSERT INTO `chitiet_dichvu` (`MaChiTietDV`, `MaBenhAn`, `MaDichVu`, `MaRang`, `SoLuong`, `DonGia`, `ThanhTien`, `GhiChu`) VALUES
(1, 1, 2, 3, 1, 500000.00, 500000.00, 'Tram rang 36'),
(2, 2, 1, 1, 1, 300000.00, 300000.00, 'Cao voi rang');

-- --------------------------------------------------------

--
-- Table structure for table `chitiet_donthuoc`
--

CREATE TABLE `chitiet_donthuoc` (
  `MaCTDonThuoc` int(11) NOT NULL,
  `MaDonThuoc` int(11) DEFAULT NULL,
  `MaThuoc` int(11) DEFAULT NULL,
  `SoLuong` int(11) DEFAULT NULL,
  `CachDung` text DEFAULT NULL,
  `DonGia` decimal(18,2) DEFAULT NULL,
  `ThanhTien` decimal(18,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chitiet_donthuoc`
--

INSERT INTO `chitiet_donthuoc` (`MaCTDonThuoc`, `MaDonThuoc`, `MaThuoc`, `SoLuong`, `CachDung`, `DonGia`, `ThanhTien`) VALUES
(1, 1, 1, 10, '2 vien/ngay', 2000.00, 20000.00),
(2, 1, 2, 14, '2 vien/ngay', 5000.00, 70000.00),
(3, 2, 3, 30, '1 vien/ngay', 1000.00, 30000.00);

-- --------------------------------------------------------

--
-- Table structure for table `dichvu`
--

CREATE TABLE `dichvu` (
  `MaDichVu` int(11) NOT NULL,
  `TenDichVu` varchar(100) DEFAULT NULL,
  `DonGia` decimal(18,2) DEFAULT NULL,
  `MoTa` text DEFAULT NULL,
  `TrangThai` varchar(30) DEFAULT NULL,
  `ThoiGian` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dichvu`
--

INSERT INTO `dichvu` (`MaDichVu`, `TenDichVu`, `DonGia`, `MoTa`, `TrangThai`, `ThoiGian`) VALUES
(1, 'Cạo vôi răng', 300000.00, 'Lam sach cao rang', 'HoatDong', 30),
(2, 'Trám răng', 500000.00, 'Tram rang sau', 'HoatDong', 30),
(3, 'Nhổ răng', 1000000.00, 'Nho rang hu', 'HoatDong', 60),
(4, 'Khám răng tổng quát', 100000.00, 'Kham va tu van tong quat', 'HoatDong', 30),
(5, 'Đánh bóng răng', 200000.00, 'Danh bong be mat rang', 'HoatDong', 30),
(6, 'Điều trị tủy 1 chân răng', 1200000.00, 'Dieu tri tuy rang', 'HoatDong', 60),
(7, 'Tẩy trắng răng tại phòng khám', 2500000.00, 'Tay trang bang den Laser', 'HoatDong', 90),
(8, 'Lấy dấu làm mão sứ', 300000.00, 'Lay dau che tac rang su', 'HoatDong', 30),
(9, 'Bọc răng sứ', 1000000.00, 'Gan rang su co dinh', 'HoatDong', 30),
(10, 'Cấy ghép Implant', 35000000.00, 'Gan mac cai va lap ke hoach dieu tri', 'HoatDong', 120),
(11, 'Niềng răng', 15000000.00, 'Cay ghep Implant don le', 'HoatDong', 60);

-- --------------------------------------------------------

--
-- Table structure for table `donthuoc`
--

CREATE TABLE `donthuoc` (
  `MaDonThuoc` int(11) NOT NULL,
  `MaBenhAn` int(11) DEFAULT NULL,
  `NgayKeDon` datetime DEFAULT NULL,
  `LoiDan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `donthuoc`
--

INSERT INTO `donthuoc` (`MaDonThuoc`, `MaBenhAn`, `NgayKeDon`, `LoiDan`) VALUES
(1, 1, '2026-06-09 09:42:59', 'Uong sau an'),
(2, 2, '2026-06-09 09:42:59', 'Uong dung lieu');

-- --------------------------------------------------------

--
-- Table structure for table `hinhanh`
--

CREATE TABLE `hinhanh` (
  `MaHinhAnh` int(11) NOT NULL,
  `MaBenhAn` int(11) DEFAULT NULL,
  `TenHinh` varchar(255) DEFAULT NULL,
  `DuongDan` varchar(500) DEFAULT NULL,
  `LoaiHinh` varchar(50) DEFAULT NULL,
  `NgayTaiLen` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hinhanh`
--

INSERT INTO `hinhanh` (`MaHinhAnh`, `MaBenhAn`, `TenHinh`, `DuongDan`, `LoaiHinh`, `NgayTaiLen`) VALUES
(1, 1, 'rang36_truoc.jpg', 'uploads/rang36_truoc.jpg', 'TruocDieuTri', '2026-06-09 09:42:59'),
(2, 1, 'rang36_sau.jpg', 'uploads/rang36_sau.jpg', 'SauDieuTri', '2026-06-09 09:42:59');

-- --------------------------------------------------------

--
-- Table structure for table `hoadon`
--

CREATE TABLE `hoadon` (
  `MaHoaDon` int(11) NOT NULL,
  `MaBenhAn` int(11) DEFAULT NULL,
  `NgayLap` datetime DEFAULT NULL,
  `TongTien` decimal(18,2) DEFAULT NULL,
  `GiamGia` decimal(18,2) DEFAULT NULL,
  `ThanhTien` decimal(18,2) DEFAULT NULL,
  `PhuongThucThanhToan` varchar(50) DEFAULT NULL,
  `TrangThaiThanhToan` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hoadon`
--

INSERT INTO `hoadon` (`MaHoaDon`, `MaBenhAn`, `NgayLap`, `TongTien`, `GiamGia`, `ThanhTien`, `PhuongThucThanhToan`, `TrangThaiThanhToan`) VALUES
(1, 1, '2026-06-09 09:42:59', 590000.00, 0.00, 590000.00, 'TienMat', 'DaThanhToan'),
(2, 2, '2026-06-09 09:42:59', 330000.00, 0.00, 330000.00, 'ChuyenKhoan', 'DaThanhToan');

-- --------------------------------------------------------

--
-- Table structure for table `lichhen`
--

CREATE TABLE `lichhen` (
  `MaLichHen` int(11) NOT NULL,
  `MaBenhNhan` int(11) DEFAULT NULL,
  `MaBacSi` int(11) DEFAULT NULL,
  `NgayHen` date DEFAULT NULL,
  `GioHen` time DEFAULT NULL,
  `LyDoKham` text DEFAULT NULL,
  `HinhThucDat` varchar(30) DEFAULT NULL,
  `TrangThai` varchar(30) DEFAULT NULL,
  `GhiChu` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lichhen`
--

INSERT INTO `lichhen` (`MaLichHen`, `MaBenhNhan`, `MaBacSi`, `NgayHen`, `GioHen`, `LyDoKham`, `HinhThucDat`, `TrangThai`, `GhiChu`) VALUES
(1, 1, 1, '2026-06-15', '08:00:00', 'Dau rang', 'App', 'DaHoanTat', ''),
(2, 2, 1, '2026-06-16', '09:00:00', 'Kham tong quat', 'App', 'DaDuyet', ''),
(3, 3, 1, '2026-06-25', '09:00:00', 'Nhổ răng: Đặt lịch khám qua ứng dụng', 'App', 'DaDuyet', NULL),
(4, 3, 3, '2026-06-25', '11:30:00', 'Cạo vôi răng: Đặt lịch khám qua ứng dụng', 'App', 'DaDuyet', NULL),
(7, 3, 4, '2026-06-25', '11:30:00', 'Cạo vôi răng: Đặt lịch khám qua ứng dụng', 'App', 'ChoDuyet', NULL),
(11, 1, 1, '2026-06-25', '13:00:00', 'Nhổ răng: nho rang sau', 'App', 'ChoDuyet', NULL),
(12, 3, 1, '2026-06-26', '08:00:00', 'Nhổ răng: Đặt lịch khám qua ứng dụng', 'App', 'ChoDuyet', NULL),
(13, 3, 4, '2026-06-26', '11:30:00', 'Cạo vôi răng: Đặt lịch khám qua ứng dụng', 'App', 'ChoDuyet', NULL),
(14, 6, 4, '2026-06-29', '09:00:00', 'Trám răng: Đặt lịch khám qua ứng dụng', 'App', 'ChoDuyet', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `nhanvien`
--

CREATE TABLE `nhanvien` (
  `MaNhanVien` int(11) NOT NULL,
  `MaTaiKhoan` int(11) DEFAULT NULL,
  `HoTen` varchar(100) DEFAULT NULL,
  `NgaySinh` date DEFAULT NULL,
  `GioiTinh` varchar(10) DEFAULT NULL,
  `SDT` varchar(15) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `DiaChi` text DEFAULT NULL,
  `ChucVu` varchar(100) DEFAULT NULL,
  `ChuyenMon` varchar(100) DEFAULT NULL,
  `TrangThai` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nhanvien`
--

INSERT INTO `nhanvien` (`MaNhanVien`, `MaTaiKhoan`, `HoTen`, `NgaySinh`, `GioiTinh`, `SDT`, `Email`, `DiaChi`, `ChucVu`, `ChuyenMon`, `TrangThai`) VALUES
(1, 2, 'Nguyen Van Bac Si', '1985-05-10', 'Nam', '0901111111', 'bacsi@gmail.com', 'TP.HCM', 'BacSi', 'Rang Ham Mat', 'DangLam'),
(2, 3, 'Tran Thi Tiep Tan', '1998-08-20', 'Nu', '0902222222', 'tieptan@gmail.com', 'TP.HCM', 'TiepTan', 'TiepNhan', 'DangLam'),
(3, 6, 'BS. Nguyễn Văn A', '1990-01-01', 'Nam', '0903333333', 'nguyenvana@gmail.com', 'TP.HCM', 'BacSi', 'Rang Ham Mat', 'DangLam'),
(4, 7, 'BS. Lê Thị B', '1992-02-02', 'Nu', '0904444444', 'lethib@gmail.com', 'TP.HCM', 'BacSi', 'Rang Ham Mat', 'DangLam');

-- --------------------------------------------------------

--
-- Table structure for table `phieutiepnhan`
--

CREATE TABLE `phieutiepnhan` (
  `MaPhieuTiepNhan` int(11) NOT NULL,
  `MaBenhNhan` int(11) DEFAULT NULL,
  `MaLichHen` int(11) DEFAULT NULL,
  `SoThuTu` int(11) DEFAULT NULL,
  `NgayTiepNhan` datetime DEFAULT NULL,
  `TrangThaiKham` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phieutiepnhan`
--

INSERT INTO `phieutiepnhan` (`MaPhieuTiepNhan`, `MaBenhNhan`, `MaLichHen`, `SoThuTu`, `NgayTiepNhan`, `TrangThaiKham`) VALUES
(1, 1, 1, 1, '2026-06-09 09:42:59', 'DangKham'),
(2, 2, 2, 2, '2026-06-09 09:42:59', 'ChoKham');

-- --------------------------------------------------------

--
-- Table structure for table `rang`
--

CREATE TABLE `rang` (
  `MaRang` int(11) NOT NULL,
  `SoRang` varchar(10) DEFAULT NULL,
  `TenRang` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rang`
--

INSERT INTO `rang` (`MaRang`, `SoRang`, `TenRang`) VALUES
(1, '11', 'Rang Cua Phai'),
(2, '21', 'Rang Cua Trai'),
(3, '36', 'Rang Ham Duoi Trai');

-- --------------------------------------------------------

--
-- Table structure for table `taikhoan`
--

CREATE TABLE `taikhoan` (
  `MaTaiKhoan` int(11) NOT NULL,
  `MaVaiTro` int(11) DEFAULT NULL,
  `MatKhau` varchar(255) NOT NULL,
  `TrangThai` varchar(20) DEFAULT NULL,
  `MaOTP` varchar(10) DEFAULT NULL,
  `ThoiGianHetHanOTP` datetime DEFAULT NULL,
  `OTPDaXacThuc` tinyint(1) DEFAULT 0,
  `NgayTao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `taikhoan`
--

INSERT INTO `taikhoan` (`MaTaiKhoan`, `MaVaiTro`, `MatKhau`, `TrangThai`, `NgayTao`) VALUES
(1, 1, '123456', 'HoatDong', '2026-06-09 09:42:59'),
(2, 2, '123456', 'HoatDong', '2026-06-09 09:42:59'),
(3, 3, '123456', 'HoatDong', '2026-06-09 09:42:59'),
(4, 4, '123456', 'HoatDong', '2026-06-09 09:42:59'),
(5, 4, '123456', 'HoatDong', '2026-06-09 09:42:59'),
(6, 1, 'ngocnhune', 'HoatDong', '2026-06-23 20:32:43'),
(7, 1, 'anhnghine', 'HoatDong', '2026-06-24 12:18:19'),
(8, 1, 'anhnghine', 'HoatDong', '2026-06-24 12:22:26'),
(9, 1, 'xinchao', 'HoatDong', '2026-06-24 21:58:22'),
(10, 1, 'tuilanamanh', 'HoatDong', '2026-06-29 00:07:35');

-- --------------------------------------------------------

--
-- Table structure for table `theodoi_dieutri`
--

CREATE TABLE `theodoi_dieutri` (
  `MaTheoDoi` int(11) NOT NULL,
  `MaBenhAn` int(11) DEFAULT NULL,
  `NgayTheoDoi` datetime DEFAULT NULL,
  `MucDoDau` varchar(50) DEFAULT NULL,
  `TinhTrangSauDungThuoc` text DEFAULT NULL,
  `PhanHoiBenhNhan` text DEFAULT NULL,
  `TacDungPhu` text DEFAULT NULL,
  `DanhGiaBacSi` text DEFAULT NULL,
  `HuongDanThem` text DEFAULT NULL,
  `HenTaiKham` datetime DEFAULT NULL,
  `TrangThai` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `theodoi_dieutri`
--

INSERT INTO `theodoi_dieutri` (`MaTheoDoi`, `MaBenhAn`, `NgayTheoDoi`, `MucDoDau`, `TinhTrangSauDungThuoc`, `PhanHoiBenhNhan`, `TacDungPhu`, `DanhGiaBacSi`, `HuongDanThem`, `HenTaiKham`, `TrangThai`) VALUES
(1, 1, '2026-06-09 09:42:59', 'Nhe', 'Tot', 'Da giam dau', 'Khong', 'Dap ung tot', 'Tiep tuc ve sinh rang mieng', '2026-07-01 08:00:00', 'HoanThanh');

-- --------------------------------------------------------

--
-- Table structure for table `thuoc`
--

CREATE TABLE `thuoc` (
  `MaThuoc` int(11) NOT NULL,
  `TenThuoc` varchar(100) DEFAULT NULL,
  `DonViTinh` varchar(50) DEFAULT NULL,
  `DonGia` decimal(18,2) DEFAULT NULL,
  `SoLuongTon` int(11) DEFAULT NULL,
  `MoTa` text DEFAULT NULL,
  `TrangThai` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `thuoc`
--

INSERT INTO `thuoc` (`MaThuoc`, `TenThuoc`, `DonViTinh`, `DonGia`, `SoLuongTon`, `MoTa`, `TrangThai`) VALUES
(1, 'Paracetamol', 'Vien', 2000.00, 1000, 'Giam dau', 'HoatDong'),
(2, 'Amoxicillin', 'Vien', 5000.00, 500, 'Khang sinh', 'HoatDong'),
(3, 'Vitamin C', 'Vien', 1000.00, 800, 'Bo sung vitamin', 'HoatDong');

-- --------------------------------------------------------

--
-- Table structure for table `vaitro`
--

CREATE TABLE `vaitro` (
  `MaVaiTro` int(11) NOT NULL,
  `TenVaiTro` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vaitro`
--

INSERT INTO `vaitro` (`MaVaiTro`, `TenVaiTro`) VALUES
(1, 'Admin'),
(2, 'BacSi'),
(3, 'TiepTan'),
(4, 'BenhNhan');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `benhan`
--
ALTER TABLE `benhan`
  ADD PRIMARY KEY (`MaBenhAn`),
  ADD KEY `MaBenhNhan` (`MaBenhNhan`),
  ADD KEY `MaBacSi` (`MaBacSi`),
  ADD KEY `MaPhieuTiepNhan` (`MaPhieuTiepNhan`);

--
-- Indexes for table `benhnhan`
--
ALTER TABLE `benhnhan`
  ADD PRIMARY KEY (`MaBenhNhan`),
  ADD KEY `MaTaiKhoan` (`MaTaiKhoan`);

--
-- Indexes for table `chitiet_dichvu`
--
ALTER TABLE `chitiet_dichvu`
  ADD PRIMARY KEY (`MaChiTietDV`),
  ADD KEY `MaBenhAn` (`MaBenhAn`),
  ADD KEY `MaDichVu` (`MaDichVu`),
  ADD KEY `MaRang` (`MaRang`);

--
-- Indexes for table `chitiet_donthuoc`
--
ALTER TABLE `chitiet_donthuoc`
  ADD PRIMARY KEY (`MaCTDonThuoc`),
  ADD KEY `MaDonThuoc` (`MaDonThuoc`),
  ADD KEY `MaThuoc` (`MaThuoc`);

--
-- Indexes for table `dichvu`
--
ALTER TABLE `dichvu`
  ADD PRIMARY KEY (`MaDichVu`);

--
-- Indexes for table `donthuoc`
--
ALTER TABLE `donthuoc`
  ADD PRIMARY KEY (`MaDonThuoc`),
  ADD UNIQUE KEY `MaBenhAn` (`MaBenhAn`);

--
-- Indexes for table `hinhanh`
--
ALTER TABLE `hinhanh`
  ADD PRIMARY KEY (`MaHinhAnh`),
  ADD KEY `MaBenhAn` (`MaBenhAn`);

--
-- Indexes for table `hoadon`
--
ALTER TABLE `hoadon`
  ADD PRIMARY KEY (`MaHoaDon`),
  ADD KEY `MaBenhAn` (`MaBenhAn`);

--
-- Indexes for table `lichhen`
--
ALTER TABLE `lichhen`
  ADD PRIMARY KEY (`MaLichHen`),
  ADD KEY `MaBenhNhan` (`MaBenhNhan`),
  ADD KEY `MaBacSi` (`MaBacSi`);

--
-- Indexes for table `nhanvien`
--
ALTER TABLE `nhanvien`
  ADD PRIMARY KEY (`MaNhanVien`),
  ADD UNIQUE KEY `MaTaiKhoan` (`MaTaiKhoan`);

--
-- Indexes for table `phieutiepnhan`
--
ALTER TABLE `phieutiepnhan`
  ADD PRIMARY KEY (`MaPhieuTiepNhan`),
  ADD UNIQUE KEY `MaLichHen` (`MaLichHen`),
  ADD KEY `MaBenhNhan` (`MaBenhNhan`);

--
-- Indexes for table `rang`
--
ALTER TABLE `rang`
  ADD PRIMARY KEY (`MaRang`);

--
-- Indexes for table `taikhoan`
--
ALTER TABLE `taikhoan`
  ADD PRIMARY KEY (`MaTaiKhoan`),
  ADD KEY `MaVaiTro` (`MaVaiTro`);

--
-- Indexes for table `theodoi_dieutri`
--
ALTER TABLE `theodoi_dieutri`
  ADD PRIMARY KEY (`MaTheoDoi`),
  ADD KEY `MaBenhAn` (`MaBenhAn`);

--
-- Indexes for table `thuoc`
--
ALTER TABLE `thuoc`
  ADD PRIMARY KEY (`MaThuoc`);

--
-- Indexes for table `vaitro`
--
ALTER TABLE `vaitro`
  ADD PRIMARY KEY (`MaVaiTro`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `benhan`
--
ALTER TABLE `benhan`
  MODIFY `MaBenhAn` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `benhnhan`
--
ALTER TABLE `benhnhan`
  MODIFY `MaBenhNhan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `chitiet_dichvu`
--
ALTER TABLE `chitiet_dichvu`
  MODIFY `MaChiTietDV` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `chitiet_donthuoc`
--
ALTER TABLE `chitiet_donthuoc`
  MODIFY `MaCTDonThuoc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `dichvu`
--
ALTER TABLE `dichvu`
  MODIFY `MaDichVu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT for table `donthuoc`
--
ALTER TABLE `donthuoc`
  MODIFY `MaDonThuoc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `hinhanh`
--
ALTER TABLE `hinhanh`
  MODIFY `MaHinhAnh` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `hoadon`
--
ALTER TABLE `hoadon`
  MODIFY `MaHoaDon` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `lichhen`
--
ALTER TABLE `lichhen`
  MODIFY `MaLichHen` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `nhanvien`
--
ALTER TABLE `nhanvien`
  MODIFY `MaNhanVien` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `phieutiepnhan`
--
ALTER TABLE `phieutiepnhan`
  MODIFY `MaPhieuTiepNhan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `rang`
--
ALTER TABLE `rang`
  MODIFY `MaRang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `taikhoan`
--
ALTER TABLE `taikhoan`
  MODIFY `MaTaiKhoan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `theodoi_dieutri`
--
ALTER TABLE `theodoi_dieutri`
  MODIFY `MaTheoDoi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `thuoc`
--
ALTER TABLE `thuoc`
  MODIFY `MaThuoc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `vaitro`
--
ALTER TABLE `vaitro`
  MODIFY `MaVaiTro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `benhan`
--
ALTER TABLE `benhan`
  ADD CONSTRAINT `benhan_ibfk_1` FOREIGN KEY (`MaBenhNhan`) REFERENCES `benhnhan` (`MaBenhNhan`),
  ADD CONSTRAINT `benhan_ibfk_2` FOREIGN KEY (`MaBacSi`) REFERENCES `nhanvien` (`MaNhanVien`),
  ADD CONSTRAINT `benhan_ibfk_3` FOREIGN KEY (`MaPhieuTiepNhan`) REFERENCES `phieutiepnhan` (`MaPhieuTiepNhan`);

--
-- Constraints for table `benhnhan`
--
ALTER TABLE `benhnhan`
  ADD CONSTRAINT `benhnhan_ibfk_1` FOREIGN KEY (`MaTaiKhoan`) REFERENCES `taikhoan` (`MaTaiKhoan`);

--
-- Constraints for table `chitiet_dichvu`
--
ALTER TABLE `chitiet_dichvu`
  ADD CONSTRAINT `chitiet_dichvu_ibfk_1` FOREIGN KEY (`MaBenhAn`) REFERENCES `benhan` (`MaBenhAn`),
  ADD CONSTRAINT `chitiet_dichvu_ibfk_2` FOREIGN KEY (`MaDichVu`) REFERENCES `dichvu` (`MaDichVu`),
  ADD CONSTRAINT `chitiet_dichvu_ibfk_3` FOREIGN KEY (`MaRang`) REFERENCES `rang` (`MaRang`);

--
-- Constraints for table `chitiet_donthuoc`
--
ALTER TABLE `chitiet_donthuoc`
  ADD CONSTRAINT `chitiet_donthuoc_ibfk_1` FOREIGN KEY (`MaDonThuoc`) REFERENCES `donthuoc` (`MaDonThuoc`),
  ADD CONSTRAINT `chitiet_donthuoc_ibfk_2` FOREIGN KEY (`MaThuoc`) REFERENCES `thuoc` (`MaThuoc`);

--
-- Constraints for table `donthuoc`
--
ALTER TABLE `donthuoc`
  ADD CONSTRAINT `donthuoc_ibfk_1` FOREIGN KEY (`MaBenhAn`) REFERENCES `benhan` (`MaBenhAn`);

--
-- Constraints for table `hinhanh`
--
ALTER TABLE `hinhanh`
  ADD CONSTRAINT `hinhanh_ibfk_1` FOREIGN KEY (`MaBenhAn`) REFERENCES `benhan` (`MaBenhAn`);

--
-- Constraints for table `hoadon`
--
ALTER TABLE `hoadon`
  ADD CONSTRAINT `hoadon_ibfk_1` FOREIGN KEY (`MaBenhAn`) REFERENCES `benhan` (`MaBenhAn`);

--
-- Constraints for table `lichhen`
--
ALTER TABLE `lichhen`
  ADD CONSTRAINT `lichhen_ibfk_1` FOREIGN KEY (`MaBenhNhan`) REFERENCES `benhnhan` (`MaBenhNhan`),
  ADD CONSTRAINT `lichhen_ibfk_2` FOREIGN KEY (`MaBacSi`) REFERENCES `nhanvien` (`MaNhanVien`);

--
-- Constraints for table `nhanvien`
--
ALTER TABLE `nhanvien`
  ADD CONSTRAINT `nhanvien_ibfk_1` FOREIGN KEY (`MaTaiKhoan`) REFERENCES `taikhoan` (`MaTaiKhoan`);

--
-- Constraints for table `phieutiepnhan`
--
ALTER TABLE `phieutiepnhan`
  ADD CONSTRAINT `phieutiepnhan_ibfk_1` FOREIGN KEY (`MaBenhNhan`) REFERENCES `benhnhan` (`MaBenhNhan`),
  ADD CONSTRAINT `phieutiepnhan_ibfk_2` FOREIGN KEY (`MaLichHen`) REFERENCES `lichhen` (`MaLichHen`);

--
-- Constraints for table `taikhoan`
--
ALTER TABLE `taikhoan`
  ADD CONSTRAINT `taikhoan_ibfk_1` FOREIGN KEY (`MaVaiTro`) REFERENCES `vaitro` (`MaVaiTro`);

--
-- Constraints for table `theodoi_dieutri`
--
ALTER TABLE `theodoi_dieutri`
  ADD CONSTRAINT `theodoi_dieutri_ibfk_1` FOREIGN KEY (`MaBenhAn`) REFERENCES `benhan` (`MaBenhAn`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
