-- =====================================================================
-- Poliklinik Relational Database Schema (MySQL / MariaDB)
-- Author : Muhammad Fakhriy Al Farizi (Baskibo)
-- Domain : Healthcare Clinic Visit & Billing Management (3NF)
-- =====================================================================

CREATE DATABASE IF NOT EXISTS poliklinik
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE poliklinik;

-- 1. Tabel Referensi: Klinik
CREATE TABLE IF NOT EXISTS klinik (
    id_klinik CHAR(5) NOT NULL,
    nama_klinik VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_klinik)
) ENGINE=InnoDB;

-- 2. Tabel Referensi: Jenis Layanan
CREATE TABLE IF NOT EXISTS jenis_layanan (
    id_layanan CHAR(5) NOT NULL,
    jenis_layanan VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_layanan)
) ENGINE=InnoDB;

-- 3. Tabel Master: Dokter (Relasi 1:N dari Klinik)
CREATE TABLE IF NOT EXISTS dokter (
    id_dokter CHAR(5) NOT NULL,
    nama_dokter VARCHAR(50) NOT NULL,
    id_klinik CHAR(5) NOT NULL,
    PRIMARY KEY (id_dokter),
    CONSTRAINT fk_dokter_klinik
        FOREIGN KEY (id_klinik) REFERENCES klinik(id_klinik)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 4. Tabel Master: Pasien
CREATE TABLE IF NOT EXISTS pasien (
    no_pasien CHAR(6) NOT NULL,
    nama_pasien VARCHAR(50) NOT NULL,
    tgl_lahir DATE NOT NULL,
    usia INT NOT NULL,
    PRIMARY KEY (no_pasien)
) ENGINE=InnoDB;

-- Evolusi skema (ALTER TABLE): Menambahkan kolom jenis_kelamin
ALTER TABLE pasien
    ADD COLUMN jenis_kelamin ENUM('L', 'P') NOT NULL DEFAULT 'L';

-- 5. Tabel Transaksi: Kunjungan (Relasi ke Pasien, Dokter, Jenis Layanan)
CREATE TABLE IF NOT EXISTS kunjungan (
    id_kunjungan CHAR(8) NOT NULL,
    tgl_kunjungan DATE NOT NULL,
    total_bayar INT NOT NULL,
    no_pasien CHAR(6) NOT NULL,
    id_dokter CHAR(5) NOT NULL,
    id_layanan CHAR(5) NOT NULL,
    PRIMARY KEY (id_kunjungan),
    CONSTRAINT fk_kunjungan_pasien
        FOREIGN KEY (no_pasien) REFERENCES pasien(no_pasien)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_kunjungan_dokter
        FOREIGN KEY (id_dokter) REFERENCES dokter(id_dokter)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_kunjungan_layanan
        FOREIGN KEY (id_layanan) REFERENCES jenis_layanan(id_layanan)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;
