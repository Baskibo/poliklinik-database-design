-- =====================================================================
-- Poliklinik Seed Data (DML)
-- =====================================================================

USE poliklinik;

-- 1. Data Referensi Klinik
INSERT INTO klinik (id_klinik, nama_klinik) VALUES
('KL001', 'Penyakit Dalam'),
('KL002', 'Gigi'),
('KL003', 'THT'),
('KL004', 'Mata'),
('KL005', 'Umum'),
('KL006', 'Anak');

-- 2. Data Referensi Jenis Layanan
INSERT INTO jenis_layanan (id_layanan, jenis_layanan) VALUES
('LY001', 'ASKES'),
('LY002', 'JAMKESMAS'),
('LY003', 'Umum'),
('LY004', 'Swasta'),
('LY005', 'BPJS');

-- 3. Data Master Dokter
INSERT INTO dokter (id_dokter, nama_dokter, id_klinik) VALUES
('D001', 'Dr. Yudi', 'KL001'),
('D002', 'Dr. Endah', 'KL002'),
('D003', 'Dr. Lily', 'KL003'),
('D004', 'Dr. Suganda', 'KL002'),
('D005', 'Dr. Lulu', 'KL004'),
('D006', 'Dr. Nila', 'KL005'),
('D007', 'Dr. Kemal', 'KL006'),
('D008', 'Dr. Satrio', 'KL001'),
('D009', 'Dr. Rini', 'KL004');

-- Contoh INSERT menggunakan Subquery untuk resolusi FK id_klinik
INSERT INTO dokter (id_dokter, nama_dokter, id_klinik)
VALUES (
    'Dkt00',
    'Meta Meysawati',
    (SELECT id_klinik FROM klinik WHERE nama_klinik = 'Anak')
);

-- 4. Data Master Pasien
INSERT INTO pasien (no_pasien, nama_pasien, tgl_lahir, usia, jenis_kelamin) VALUES
('P19002', 'Anto', '1978-02-12', 43, 'L'),
('P19025', 'Imansyah', '1996-11-09', 25, 'P'),
('P19100', 'Arianto', '1969-04-24', 52, 'L'),
('P20002', 'Sintawati', '1973-04-07', 48, 'P'),
('P20008', 'Rinaldi', '1971-10-06', 50, 'L'),
('P20223', 'Lestari', '1972-08-17', 49, 'P'),
('P21013', 'Tania', '2016-02-08', 5, 'P'),
('P21020', 'Kurniawan', '1987-07-10', 34, 'L'),
('P21037', 'Elisa', '1980-11-12', 40, 'P'),
('P21105', 'Rudianto', '2000-03-02', 21, 'L');

-- 5. Data Transaksi Kunjungan
INSERT INTO kunjungan (id_kunjungan, tgl_kunjungan, total_bayar, no_pasien, id_dokter, id_layanan) VALUES
('KJ000001', '2021-11-10', 245000, 'P19002', 'D001', 'LY001'),
('KJ000002', '2021-11-10', 415000, 'P19025', 'D002', 'LY003'),
('KJ000003', '2021-11-10', 158000, 'P19100', 'D003', 'LY002'),
('KJ000004', '2021-11-10', 215000, 'P20002', 'D004', 'LY001'),
('KJ000005', '2021-11-10', 112000, 'P20008', 'D005', 'LY002'),
('KJ000006', '2021-11-10', 85000,  'P20223', 'D006', 'LY002'),
('KJ000007', '2021-11-10', 235000, 'P21013', 'D007', 'LY003'),
('KJ000008', '2021-11-10', 330000, 'P21020', 'D008', 'LY003'),
('KJ000009', '2021-11-10', 165000, 'P21037', 'D009', 'LY001'),
('KJ000010', '2021-11-10', 160000, 'P21105', 'D006', 'LY003');
