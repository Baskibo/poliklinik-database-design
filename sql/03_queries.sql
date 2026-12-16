-- =====================================================================
-- Poliklinik Analytical & Operational SQL Queries
-- =====================================================================

USE poliklinik;

-- 1. Verifikasi Struktur Tabel
DESCRIBE klinik;
DESCRIBE jenis_layanan;
DESCRIBE dokter;
DESCRIBE pasien;
DESCRIBE kunjungan;

-- 2. Filter Data Pasien Berdasarkan Jenis Kelamin
SELECT no_pasien, nama_pasien, usia
FROM pasien
WHERE jenis_kelamin = 'L';

-- 3. Multi-Table JOIN: Daftar Kunjungan dengan Total Bayar < Rp 300.000
SELECT
    p.no_pasien,
    p.nama_pasien,
    d.nama_dokter,
    k.total_bayar
FROM kunjungan k
JOIN pasien p ON k.no_pasien = p.no_pasien
JOIN dokter d ON k.id_dokter = d.id_dokter
WHERE k.total_bayar < 300000
ORDER BY k.total_bayar DESC;

-- 4. Full 5-Table JOIN: Detail Lengkap Kunjungan, Poli Klinik, Dokter, & Jenis Layanan
SELECT
    k.id_kunjungan,
    k.tgl_kunjungan,
    p.nama_pasien,
    d.nama_dokter,
    kl.nama_klinik,
    jl.jenis_layanan,
    k.total_bayar
FROM kunjungan k
JOIN pasien p ON k.no_pasien = p.no_pasien
JOIN dokter d ON k.id_dokter = d.id_dokter
JOIN klinik kl ON d.id_klinik = kl.id_klinik
JOIN jenis_layanan jl ON k.id_layanan = jl.id_layanan
ORDER BY k.id_kunjungan;

-- 5. Agregasi: Total Pendapatan & Jumlah Kunjungan per Poli Klinik
SELECT
    kl.nama_klinik,
    COUNT(k.id_kunjungan) AS jumlah_kunjungan,
    SUM(k.total_bayar) AS total_pendapatan,
    ROUND(AVG(k.total_bayar), 0) AS rata_rata_bayar
FROM klinik kl
LEFT JOIN dokter d ON kl.id_klinik = d.id_klinik
LEFT JOIN kunjungan k ON d.id_dokter = k.id_dokter
GROUP BY kl.id_klinik, kl.nama_klinik
ORDER BY total_pendapatan DESC;

-- 6. Agregasi: Distribusi Kunjungan per Jenis Layanan Penjamin
SELECT
    jl.jenis_layanan,
    COUNT(k.id_kunjungan) AS total_kunjungan,
    COALESCE(SUM(k.total_bayar), 0) AS total_nominal
FROM jenis_layanan jl
LEFT JOIN kunjungan k ON jl.id_layanan = k.id_layanan
GROUP BY jl.id_layanan, jl.jenis_layanan
ORDER BY total_kunjungan DESC;

-- 7. Subquery: Pasien dengan Pembayaran di Atas Rata-Rata Seluruh Kunjungan
SELECT
    p.no_pasien,
    p.nama_pasien,
    k.total_bayar
FROM kunjungan k
JOIN pasien p ON k.no_pasien = p.no_pasien
WHERE k.total_bayar > (SELECT AVG(total_bayar) FROM kunjungan)
ORDER BY k.total_bayar DESC;
