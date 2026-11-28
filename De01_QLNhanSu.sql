/* ============================================================
   DE SO 01 - CSDL QLNhanSu  (Lap trinh ung dung Windows)
   Chay trong SQL Server Management Studio (SSMS) bang F5
   ============================================================ */
IF DB_ID('QLNhanSu') IS NOT NULL
BEGIN
    ALTER DATABASE QLNhanSu SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE QLNhanSu;
END
GO
CREATE DATABASE QLNhanSu;
GO
USE QLNhanSu;
GO

/* ---------- BANG PHONGBAN ---------- */
CREATE TABLE PhongBan
(
    MaPB    NVARCHAR(10)  NOT NULL PRIMARY KEY,
    TenPB   NVARCHAR(100) NOT NULL
);
GO

/* ---------- BANG NHANVIEN ---------- */
CREATE TABLE NhanVien
(
    MaNV        NVARCHAR(10) NOT NULL PRIMARY KEY,
    HoTen       NVARCHAR(50) NOT NULL,
    GioiTinh    BIT          NOT NULL,        -- 1: Nam, 0: Nu
    NgaySinh    DATE         NOT NULL,
    MaPB        NVARCHAR(10) NOT NULL,
    HeSoLuong   FLOAT        NOT NULL,
    NgayVaoLam  DATE         NOT NULL,
    CONSTRAINT FK_NhanVien_PhongBan FOREIGN KEY (MaPB) REFERENCES PhongBan(MaPB)
);
GO

/* ---------- DU LIEU MAU ---------- */
INSERT INTO PhongBan (MaPB, TenPB) VALUES
('PB01', N'Phòng Kỹ thuật'),
('PB02', N'Phòng Kinh doanh'),
('PB03', N'Phòng Kế toán'),
('PB04', N'Phòng Hành chính'),
('PB05', N'Phòng Nhân sự');
GO

INSERT INTO NhanVien (MaNV, HoTen, GioiTinh, NgaySinh, MaPB, HeSoLuong, NgayVaoLam) VALUES
('NV001', N'Nguyễn Văn An',      1, '1990-03-12', 'PB01', 4.20, '2015-06-01'),
('NV002', N'Trần Thị Bình',      0, '1995-07-25', 'PB02', 3.10, '2018-09-15'),
('NV003', N'Lê Hoàng Cường',     1, '1988-11-02', 'PB01', 6.50, '2010-02-20'),
('NV004', N'Phạm Thị Dung',      0, '1998-01-18', 'PB03', 2.34, '2020-04-01'),
('NV005', N'Hoàng Minh Đức',     1, '1992-05-30', 'PB01', 5.00, '2016-08-10'),
('NV006', N'Vũ Thị Hằng',        0, '1994-09-14', 'PB05', 3.80, '2017-11-05'),
('NV007', N'Đặng Quốc Huy',      1, '1985-12-08', 'PB04', 7.20, '2009-01-12'),
('NV008', N'Bùi Thị Lan',        0, '1999-04-22', 'PB02', 2.80, '2021-07-01'),
('NV009', N'Ngô Văn Nam',        1, '1993-08-19', 'PB03', 4.60, '2016-03-18'),
('NV010', N'Đỗ Thị Oanh',        0, '1996-02-05', 'PB05', 3.40, '2019-05-20'),
('NV011', N'Phan Văn Phúc',      1, '1991-10-27', 'PB02', 5.80, '2014-10-01'),
('NV012', N'Trịnh Thị Quỳnh',    0, '2000-06-16', 'PB04', 2.50, '2022-09-12'),
('NV013', N'Lý Văn Sơn',         1, '1987-07-07', 'PB01', 8.00, '2008-05-05'),
('NV014', N'Hoàng Thị Thu',      0, '1997-11-11', 'PB03', 3.60, '2019-12-01');
GO

/* ---------- KIEM TRA ---------- */
SELECT nv.MaNV, nv.HoTen,
       CASE WHEN nv.GioiTinh = 1 THEN N'Nam' ELSE N'Nữ' END AS GioiTinh,
       nv.NgaySinh, pb.TenPB, nv.HeSoLuong,
       nv.HeSoLuong * 2340000 AS Luong,
       nv.NgayVaoLam
FROM NhanVien nv
JOIN PhongBan pb ON pb.MaPB = nv.MaPB
ORDER BY pb.MaPB, nv.MaNV;
GO

/* ---------- CHUOI KET NOI (dan vao App.config) ----------
   Data Source=.;Initial Catalog=QLNhanSu;Integrated Security=True
   (neu dung SQL Server Express: Data Source=.\SQLEXPRESS)
----------------------------------------------------------- */
