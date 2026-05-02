CREATE DATABASE QuanLyRapPhim;
USE QuanLyRapPhim;


CREATE TABLE PhongChieu (
    id INT PRIMARY KEY,
    ten_phong VARCHAR(50),
    trang_thai VARCHAR(20) -- hoat_dong | bao_tri
);

CREATE TABLE Phim (
    id INT PRIMARY KEY,
    ten_phim VARCHAR(100)
);

CREATE TABLE KhachHang (
    id INT PRIMARY KEY,
    ten VARCHAR(100),
    so_dien_thoai VARCHAR(15)
);

CREATE TABLE LichChieu (
    id INT PRIMARY KEY,
    phim_id INT,
    phong_id INT,
    thoi_gian DATETIME,
    FOREIGN KEY (phim_id) REFERENCES Phim(id),
    FOREIGN KEY (phong_id) REFERENCES PhongChieu(id)
);

CREATE TABLE Ve (
    id INT PRIMARY KEY,
    lich_chieu_id INT,
    khach_hang_id INT,
    trang_thai VARCHAR(20), -- da_dat | da_huy
    FOREIGN KEY (lich_chieu_id) REFERENCES LichChieu(id),
    FOREIGN KEY (khach_hang_id) REFERENCES KhachHang(id)
);


INSERT INTO PhongChieu VALUES
(1, 'Phòng 1', 'hoat_dong'),
(2, 'Phòng 2', 'hoat_dong');

INSERT INTO Phim VALUES
(1, 'Avengers'),
(2, 'Batman'),
(3, 'Phim bi cam');

INSERT INTO KhachHang VALUES
(1, 'Nguyen Van A', '0987654321'),
(2, 'Tran Thi B', '0912345678');

INSERT INTO LichChieu VALUES
(1, 1, 1, '2026-05-03 18:00:00'),
(2, 2, 1, '2026-05-03 20:00:00'),
(3, 3, 2, '2026-05-03 22:00:00');

INSERT INTO Ve VALUES
(1, 1, 1, 'da_dat'),
(2, 2, 1, 'da_dat'),
(3, 3, 2, 'da_dat');



START TRANSACTION;


UPDATE PhongChieu
SET trang_thai = 'bao_tri'
WHERE id = 1;


UPDATE LichChieu
SET phong_id = 2
WHERE phong_id = 1;


UPDATE Ve
SET trang_thai = 'da_huy'
WHERE khach_hang_id IN (
    SELECT id FROM KhachHang
    WHERE so_dien_thoai = '0987654321'
);




DELETE FROM Ve
WHERE lich_chieu_id IN (
    SELECT id FROM LichChieu WHERE phim_id = 3
);


DELETE FROM LichChieu
WHERE phim_id = 3;

-- Xóa phim
DELETE FROM Phim
WHERE id = 3;

COMMIT;


SELECT * FROM PhongChieu;
SELECT * FROM LichChieu;
SELECT * FROM Ve;
SELECT * FROM Phim;