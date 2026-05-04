DROP DATABASE IF EXISTS db_smartrent_motor;
CREATE DATABASE db_smartrent_motor;
USE db_smartrent_motor;


CREATE TABLE users (
    id_user INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'user') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE kategori_motor (
    id_kategori INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(50) NOT NULL
);


CREATE TABLE motor (
    id_motor INT AUTO_INCREMENT PRIMARY KEY,
    nama_motor VARCHAR(100) NOT NULL,
    plat_nomor VARCHAR(20) UNIQUE NOT NULL,
    harga_sewa DECIMAL(10,2) NOT NULL,
    status ENUM('tersedia', 'disewa', 'maintenance') DEFAULT 'tersedia',
    id_kategori INT,
    FOREIGN KEY (id_kategori) REFERENCES kategori_motor(id_kategori)
);

CREATE TABLE transaksi (
    id_transaksi INT AUTO_INCREMENT PRIMARY KEY,
    id_user INT,
    id_motor INT,
    tanggal_sewa DATETIME,
    tanggal_kembali DATETIME,
    status ENUM('pending', 'dibayar', 'disewa', 'terlambat', 'selesai') DEFAULT 'pending',
    FOREIGN KEY (id_user) REFERENCES users(id_user),
    FOREIGN KEY (id_motor) REFERENCES motor(id_motor)
);


CREATE TABLE pembayaran (
    id_pembayaran INT AUTO_INCREMENT PRIMARY KEY,
    id_transaksi INT,
    metode_pembayaran VARCHAR(50),
    total_bayar DECIMAL(10,2),
    deposit DECIMAL(10,2),
    status ENUM('pending', 'berhasil', 'gagal') DEFAULT 'pending',
    tanggal_bayar DATETIME,
    FOREIGN KEY (id_transaksi) REFERENCES transaksi(id_transaksi)
);

CREATE TABLE denda (
    id_denda INT AUTO_INCREMENT PRIMARY KEY,
    id_transaksi INT,
    jumlah_denda DECIMAL(10,2),
    status_bayar ENUM('belum_bayar', 'sudah_bayar') DEFAULT 'belum_bayar',
    FOREIGN KEY (id_transaksi) REFERENCES transaksi(id_transaksi)
);

-- NOTIFIKASI
CREATE TABLE notifikasi (
    id_notifikasi INT AUTO_INCREMENT PRIMARY KEY,
    id_user INT,
    pesan TEXT,
    status ENUM('dibaca', 'belum_dibaca') DEFAULT 'belum_dibaca',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_user) REFERENCES users(id_user)
);

CREATE TABLE review (
    id_review INT AUTO_INCREMENT PRIMARY KEY,
    id_user INT,
    id_motor INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    komentar TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_user) REFERENCES users(id_user),
    FOREIGN KEY (id_motor) REFERENCES motor(id_motor)
);


CREATE TABLE verifikasi_user (
    id_verifikasi INT AUTO_INCREMENT PRIMARY KEY,
    id_user INT,
    foto_ktp VARCHAR(255),
    foto_sim VARCHAR(255),
    status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
    tanggal_upload TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_user) REFERENCES users(id_user)
);

-- DEPOSIT LOG
CREATE TABLE deposit_log (
    id_deposit INT AUTO_INCREMENT PRIMARY KEY,
    id_transaksi INT,
    jumlah DECIMAL(10,2),
    status ENUM('ditahan', 'dikembalikan', 'dipotong') NOT NULL,
    tanggal TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_transaksi) REFERENCES transaksi(id_transaksi)
);



INSERT INTO kategori_motor (nama_kategori) VALUES
('Matic'), ('Sport'), ('Bebek');

INSERT INTO motor (nama_motor, plat_nomor, harga_sewa, status, id_kategori) VALUES
('Honda Beat', 'L 1234 AB', 50000, 'tersedia', 1),
('Yamaha NMAX', 'L 5678 CD', 90000, 'tersedia', 1),
('CBR 150R', 'L 9999 EF', 120000, 'tersedia', 2),
('Supra X', 'L 2222 GH', 60000, 'tersedia', 3);

INSERT INTO users (nama, email, password, role) VALUES
('Admin', 'admin@gmail.com', 'admin123', 'admin'),
('Budi', 'budi@gmail.com', '123456', 'user'),
('Siti', 'siti@gmail.com', '123456', 'user');

INSERT INTO verifikasi_user (id_user, foto_ktp, foto_sim, status) VALUES
(2, 'ktp_budi.jpg', 'sim_budi.jpg', 'approved'),
(3, 'ktp_siti.jpg', 'sim_siti.jpg', 'pending');

INSERT INTO transaksi (id_user, id_motor, tanggal_sewa, tanggal_kembali, status) VALUES
(2, 1, '2026-04-29 08:00:00', '2026-04-30 08:00:00', 'pending');

INSERT INTO pembayaran (id_transaksi, metode_pembayaran, total_bayar, deposit, status, tanggal_bayar) VALUES
(1, 'gopay', 50000, 100000, 'berhasil', NOW());

UPDATE transaksi SET status = 'dibayar' WHERE id_transaksi = 1;

INSERT INTO deposit_log (id_transaksi, jumlah, status) VALUES
(1, 100000, 'ditahan');

INSERT INTO denda (id_transaksi, jumlah_denda, status_bayar) VALUES
(1, 20000, 'belum_bayar');

INSERT INTO notifikasi (id_user, pesan) VALUES
(2, 'Motor hampir habis masa sewa!'),
(2, 'Anda terlambat mengembalikan motor.');

INSERT INTO review (id_user, id_motor, rating, komentar) VALUES
(2, 1, 5, 'Motor enak dipakai'),
(2, 2, 4, 'Bagus tapi agak berat');
