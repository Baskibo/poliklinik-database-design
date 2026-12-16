# Perancangan & Implementasi Basis Data Relasional Poliklinik (MariaDB / MySQL)

Proyek perancangan basis data relasional *end-to-end* untuk sistem manajemen layanan kesehatan **Poliklinik**, dimulai dari pemodelan konseptual (**ER-Diagram**), pemetaan skema logik & normalisasi, klasifikasi entitas (**Master, Referensi, Transaksi**), hingga implementasi DDL/DML dan query relasional di **MariaDB / MySQL**.

---

## 1. Entity Relationship Diagram (ERD)

Sistem terdiri dari 5 entitas utama dengan kardinalitas relasi `1:N`:
* `klinik (1) ──< memiliki >── (N) dokter`
* `dokter (1) ──< menangani >── (N) kunjungan`
* `pasien (1) ──< melakukan >── (N) kunjungan`
* `jenis_layanan (1) ──< digunakan >── (N) kunjungan`

![ER-Diagram Poliklinik](diagrams/01-erd-poliklinik.png)

---

## 2. Normalisasi & Klasifikasi Tabel

Struktur basis data telah memenuhi **Normalisasi 3NF (Third Normal Form)**:
* **1NF:** Seluruh atribut bersifat atomik (tidak ada *repeating groups* atau nilai ganda dalam satu sel).
* **2NF:** Setiap tabel memiliki *Primary Key* tunggal (`id_klinik`, `id_dokter`, `no_pasien`, `id_layanan`, `id_kunjungan`) sehingga tidak ada *partial dependency*.
* **3NF:** Atribut non-kunci tidak bergantung secara transitif pada atribut non-kunci lain (nama klinik dipisah ke tabel `klinik`, nama dokter ke `dokter`, dan kategori penjamin ke `jenis_layanan`).

| Kategori Data | Tabel | Primary Key | Foreign Key | Peran dalam Sistem |
| :--- | :--- | :--- | :--- | :--- |
| **Data Referensi** | `klinik` | `id_klinik` | — | Daftar unit poli klinik (Penyakit Dalam, Gigi, THT, Mata, Umum, Anak) |
| **Data Referensi** | `jenis_layanan` | `id_layanan` | — | Kategori layanan/penjamin (ASKES, JAMKESMAS, Umum, Swasta, BPJS) |
| **Data Master** | `dokter` | `id_dokter` | `id_klinik` | Data pokok tenaga medis beserta penempatan poli kliniknya |
| **Data Master** | `pasien` | `no_pasien` | — | Data pokok pasien terdaftar (`nama_pasien`, `tgl_lahir`, `usia`, `jenis_kelamin`) |
| **Data Transaksi** | `kunjungan` | `id_kunjungan` | `no_pasien`, `id_dokter`, `id_layanan` | Catatan transaksi kunjungan pasien beserta `tgl_kunjungan` & `total_bayar` |

---

## 3. Implementasi MariaDB & Contoh Query

### Pembuatan Skema & Foreign Key (`01_schema.sql`)
![DDL Foreign Key Kunjungan](diagrams/02-ddl-foreign-key-kunjungan.png)

### Verifikasi Struktur (`DESCRIBE`)
![Describe Schema Tables](diagrams/03-describe-schema-tables.png)

### Multi-Table `JOIN` & `Subquery` (`03_queries.sql`)
```sql
-- Menampilkan pasien, dokter pemeriksa, dan kunjungan dengan total bayar < Rp 300.000
SELECT p.no_pasien, p.nama_pasien, d.nama_dokter
FROM kunjungan k
JOIN pasien p ON k.no_pasien = p.no_pasien
JOIN dokter d ON k.id_dokter = d.id_dokter
WHERE k.total_bayar < 300000;
```
![Join Query Result](diagrams/04-join-query-result.png)

---

## Cara Menjalankan

```bash
mysql -u root -p < sql/01_schema.sql
mysql -u root -p < sql/02_seed_data.sql
mysql -u root -p < sql/03_queries.sql
```
