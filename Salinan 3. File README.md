# DOKUMENTASI SINGKAT APLIKASI
## SIM-LAB PIF — Sistem Informasi Inventaris Laboratorium

**Disusun untuk Memenuhi Ujian Akhir Semester (UAS)**  
**Mata Kuliah:** Pemrograman CMS  
**Semester / TA:** Gasal 2026/2027  
**Dosen Pengampu:** Krisna Raditya Pratama, M.Pd.  
**Program Studi:** Pendidikan Informatika — Fakultas Keguruan dan Ilmu Pendidikan  
**Universitas Trunojoyo Madura**

* **Nama Mahasiswa:** [Nama Lengkap Anda]
* **NIM:** [NIM Anda]
* **Kelas:** [5B / 5C]
* **Tautan Repositori GitHub:** [https://github.com/username/NIM_Nama_InventarisLab]

---

## 1. Deskripsi Masalah
Program Studi Pendidikan Informatika Universitas Trunojoyo Madura memiliki beberapa ruang praktikum utama, yaitu **Laboratorium Komputasi dan Jaringan Komputer (KOMJAR)**, **Laboratorium Sistem Informasi Pendidikan (SIP)**, dan **Bengkel Elektronika Pendidikan (BEP)**. Setiap laboratorium menyimpan berbagai perangkat keras, jaringan, multimedia, elektronika, dan furnitur yang rutin digunakan untuk kegiatan praktikum mahasiswa.

Pencatatan inventaris secara manual (kertas atau berkas terpisah) menimbulkan beberapa kendala bagi Asisten Laboratorium, antara lain:
1. Sulit memantau jumlah total unit dan kondisi perangkat (*Baik*, *Rusak Ringan*, atau *Rusak Berat*) secara cepat di masing-masing laboratorium.
2. Risiko duplikasi kode barang dan data yang tidak sinkron saat terjadi penambahan, pembaruan, atau penghapusan aset.
3. Pencarian data barang tertentu berdasarkan ruangan laboratorium atau kategori membutuhkan waktu lama.

---

## 2. Tujuan Aplikasi
Aplikasi **SIM-LAB PIF** dikembangkan menggunakan **PHP, CodeIgniter 3 (MVC), MySQL, dan Bootstrap 5** dengan tujuan:
1. Menyediakan sistem pengelolaan inventaris laboratorium berbasis web yang terpusat bagi Asisten Laboratorium.
2. Mempermudah proses pencatatan, pembaruan kondisi, dan penghapusan data barang (*Create, Read, Update, Delete*) secara akurat dan tervalidasi.
3. Menyajikan ringkasan statistik jumlah jenis barang dan total unit pada setiap laboratorium (KOMJAR, SIP, dan BEP) melalui halaman Dashboard.
4. Menyediakan antarmuka yang responsif, modern, serta mendukung kebutuhan aksesibilitas pengguna di perangkat desktop maupun mobile.

---

## 3. Fitur Aplikasi

### A. Fitur Utama (Wajib)
1. **Halaman Utama (Dashboard):** Menampilkan identitas aplikasi (SIM-LAB PIF beserta logo Prodi), ringkasan total jenis barang dan total keseluruhan unit, serta kartu ringkasan per laboratorium (KOMJAR, SIP, BEP) dalam tata letak responsif 3 kolom.
2. **Daftar Data Inventaris (Read):** Menampilkan seluruh data barang hasil relasi (*JOIN*) tabel `barang`, `laboratorium`, dan `kategori` dalam tabel Bootstrap yang responsif.
3. **Tambah & Ubah Data via Modal Lightbox (Create & Update):** Form tambah dan edit data dimuat langsung pada halaman yang sama menggunakan pop-up modal agar alur kerja lebih cepat.
4. **Hapus Data dengan Konfirmasi (Delete):** Setiap aksi penghapusan dilengkapi dialog konfirmasi interaktif menggunakan **SweetAlert2** untuk mencegah penghapusan tidak sengaja.
5. **Validasi Form & Umpan Balik:** Validasi server-side menggunakan library `form_validation` CodeIgniter 3 (kolom wajib, keunikan kode barang, dan jumlah berupa angka non-negatif) serta notifikasi *Floating Toast* (berhasil) dan modal peringatan (gagal) menggunakan *session flashdata* dan SweetAlert2.
6. **Pola Arsitektur MVC (CodeIgniter 3):** Pemisahan kode yang jelas antara **Model** (`Auth_model`, `Barang_model`, `Master_model`), **Controller** (`Auth`, `Dashboard`, `Barang`, `Laboratorium`, `Kategori`), dan **View** (`templates/`, `auth/`, `dashboard/`, `barang/`, `laboratorium/`, `kategori/`).

### B. Fitur Tambahan (Nilai Tambah)
1. **Autentikasi Login Asisten Lab:** Halaman login dengan proteksi *session* di seluruh controller, enkripsi password (`password_verify`), serta tombol *toggle* lihat/sembunyikan password.
2. **Filter, Pencarian, & Pagination:** Menyaring daftar inventaris berdasarkan laboratorium, pencarian berdasarkan kode/nama/kategori, serta pembagian halaman (*pagination*) dengan opsi jumlah baris per halaman (5, 10, 25, 50).
3. **Data Master (Kelola Laboratorium & Kategori):** Fitur CRUD penuh untuk mengelola daftar laboratorium dan kategori barang, dilengkapi validasi relasi agar data master yang masih digunakan oleh data barang tidak dapat dihapus.
4. **Sidebar Responsif & Collapsible:** Sidebar desktop yang menempel (*sticky*) sesuai tinggi layar dan dapat diperkecil (*collapse*) menjadi mode ringkas ikon, serta sidebar *Offcanvas* untuk layar mobile.
5. **Pengaturan Tampilan & Aksesibilitas (Floating Customizer):** Panel pengaturan melayang di pojok kanan bawah yang tersimpan otomatis di `localStorage`, mencakup 5 gaya tampilan (*Modern*, *Glass/Kaca*, *Flat Putih*, *Dark Mode*, *Kontras Tinggi*), 4 palet warna, 4 pilihan font (termasuk *Atkinson Hyperlegible* ramah aksesibilitas), dan 4 skala ukuran teks (90%–120%).

---

## 4. Struktur Tabel Database (`inventaris_lab`)
Aplikasi menggunakan database MySQL bernama **`inventaris_lab`** dengan 4 tabel (3 tabel berelasi dan 1 tabel autentikasi pengguna) yang seluruhnya diisi menggunakan data *dummy*.

### 4.1. Tabel `laboratorium`
Menyimpan data master ruangan laboratorium praktikum.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id_lab` | `INT(11)` | Primary Key, Auto Increment |
| `kode_lab` | `VARCHAR(10)` | NOT NULL, UNIQUE (Contoh: `KOMJAR`, `SIP`, `BEP`) |
| `nama_lab` | `VARCHAR(100)` | NOT NULL |
| `lokasi` | `VARCHAR(100)` | NULL (Lokasi gedung/lantai) |

### 4.2. Tabel `kategori`
Menyimpan data master kategori perangkat inventaris.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id_kategori` | `INT(11)` | Primary Key, Auto Increment |
| `nama_kategori` | `VARCHAR(50)` | NOT NULL |

### 4.3. Tabel `barang`
Tabel utama untuk menyimpan transaksi CRUD data inventaris barang.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id_barang` | `INT(11)` | Primary Key, Auto Increment |
| `kode_barang` | `VARCHAR(20)` | NOT NULL, UNIQUE (Contoh: `KMJ-001`, `SIP-001`, `BEP-001`) |
| `nama_barang` | `VARCHAR(150)` | NOT NULL |
| `id_lab` | `INT(11)` | Foreign Key $\rightarrow$ `laboratorium.id_lab` (`ON DELETE RESTRICT`, `ON UPDATE CASCADE`) |
| `id_kategori` | `INT(11)` | Foreign Key $\rightarrow$ `kategori.id_kategori` (`ON DELETE RESTRICT`, `ON UPDATE CASCADE`) |
| `jumlah` | `INT(11)` | NOT NULL, Default `0` |
| `kondisi` | `ENUM` | `'Baik'`, `'Rusak Ringan'`, `'Rusak Berat'` (Default `'Baik'`) |
| `keterangan` | `TEXT` | NULL (Catatan tambahan opsional) |
| `updated_at` | `TIMESTAMP` | Otomatis tercatat saat data dibuat/diperbarui |

### 4.4. Tabel `users`
Menyimpan akun pengelola (Asisten Laboratorium) untuk fitur autentikasi.

| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id_user` | `INT(11)` | Primary Key, Auto Increment |
| `username` | `VARCHAR(50)` | NOT NULL, UNIQUE (Dummy: `aslab`) |
| `password` | `VARCHAR(255)` | NOT NULL, di-hash dengan `bcrypt` (Dummy: `password`) |
| `nama_lengkap` | `VARCHAR(100)` | NOT NULL |
| `jabatan` | `VARCHAR(50)` | NOT NULL, Default `'Asisten Lab'` |

---

## 5. Tangkapan Layar (Screenshot) Aplikasi

*(Simpan seluruh file tangkapan layar pada folder `docs/screenshots/` sesuai nama file di bawah ini agar gambar tampil otomatis di GitHub)*

### 5.1. Halaman Login Asisten Lab
![Halaman Login](docs/screenshots/01-login.png)

### 5.2. Halaman Utama (Dashboard)
![Halaman Dashboard](docs/screenshots/02-dashboard.png)

### 5.3. Daftar Data Inventaris (Read, Filter, Pencarian, & Pagination)
![Data Inventaris](docs/screenshots/03-data-inventaris.png)

### 5.4. Modal Tambah Data Barang (Create)
![Modal Tambah Barang](docs/screenshots/04-tambah-barang.png)

### 5.5. Modal Edit Data Barang (Update)
![Modal Edit Barang](docs/screenshots/05-edit-barang.png)

### 5.6. Konfirmasi Hapus & Notifikasi SweetAlert2 (Delete)
![Konfirmasi Hapus](docs/screenshots/06-hapus-barang.png)

### 5.7. Data Master (Kelola Laboratorium & Kategori)
![Kelola Laboratorium](docs/screenshots/07-kelola-lab.png)
![Kelola Kategori](docs/screenshots/08-kelola-kategori.png)

### 5.8. Fitur Aksesibilitas, Customizer Tema, & Tampilan Mobile
![Customizer Tema](docs/screenshots/09-customizer-tema.png)
![Tampilan Mobile](docs/screenshots/10-mobile-view.png)

---

## 6. Keterangan Teknologi & Integritas Akademik
* **Teknologi & Pustaka:** PHP, CodeIgniter 3 (`v3.1.13`), MySQL/MariaDB (Laragon & phpMyAdmin), Bootstrap 5.3, Bootstrap Icons, SweetAlert2, serta Google Fonts (*Plus Jakarta Sans, Inter, Poppins, Atkinson Hyperlegible*).
* **Pernyataan Sumber & Bantuan AI:** Proyek ini dikembangkan secara individu. Dalam proses perancangan struktur database, penyusunan pola MVC CodeIgniter 3, kustomisasi antarmuka Bootstrap/CSS, dan *debugging* kompatibilitas PHP 8+, penulis memanfaatkan bantuan AI (Gemini) sebagai referensi teknis. Seluruh kode telah diimplementasikan, diuji, dan dipahami alur kerjanya secara mandiri.