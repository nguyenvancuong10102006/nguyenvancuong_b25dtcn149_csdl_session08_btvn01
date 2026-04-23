CREATE DATABASE QuanLyBanHang;
USE QuanLyBanHang;

CREATE TABLE DanhMuc (
    MaDM INT PRIMARY KEY,
    TenDM VARCHAR(255)
);

CREATE TABLE SanPham (
    MaSP INT PRIMARY KEY,
    TenSP VARCHAR(255),
    GiaBan DECIMAL(15, 2),
    MaDM INT
);

CREATE TABLE KhachHang (
    MaKH INT PRIMARY KEY,
    HoTen VARCHAR(255),
    Email VARCHAR(255),
    GioiTinh VARCHAR(10),
    NgaySinh DATE
);

CREATE TABLE DonHang (
    MaDH INT PRIMARY KEY,
    MaKH INT,
    NgayDat DATE
);

CREATE TABLE ChiTietDonHang (
    MaDH INT,
    MaSP INT,
    SoLuong INT,
    GiaLuuTru DECIMAL(15, 2),
    PRIMARY KEY (MaDH, MaSP)
);

INSERT INTO DanhMuc VALUES 
(1, 'Dien thoai'), 
(2, 'Laptop');
INSERT INTO SanPham VALUES 
(101, 'iPhone 14', 20000000, 1), 
(102, 'Macbook Air', 25000000, 2), 
(103, 'Oppo A5', 5000000, 1);

INSERT INTO KhachHang VALUES 
(1, 'Nguyen Van A', 'ana@gmail.com', 'Nam', '2000-01-01'), 
(2, 'Le Thi B', 'bl@gmail.com', 'Nu', '1995-10-10');

INSERT INTO DonHang VALUES 
(501, 1, '2026-04-01'), 
(502, 2, '2026-04-05');

INSERT INTO ChiTietDonHang VALUES 
(501, 101, 1, 20000000), 
(501, 103, 2, 5000000), 
(502, 102, 1, 25000000);

SELECT * FROM SanPham WHERE GiaBan > 10000000;

SELECT HoTen, Email FROM KhachHang WHERE GioiTinh = 'Nam';

SELECT SanPham.TenSP, DanhMuc.TenDM
FROM SanPham
INNER JOIN DanhMuc ON SanPham.MaDM = DanhMuc.MaDM;

SELECT MaDM, COUNT(MaSP) AS SoLuongSanPham
FROM SanPham
GROUP BY MaDM;

SELECT MaDH, SUM(SoLuong * GiaLuuTru) AS TongTienDonHang
FROM ChiTietDonHang
GROUP BY MaDH;

SELECT TenSP FROM SanPham 
WHERE GiaBan = (SELECT MAX(GiaBan) FROM SanPham);