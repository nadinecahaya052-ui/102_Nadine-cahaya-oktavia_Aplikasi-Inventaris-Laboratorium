-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 12, 2026 at 03:04 PM
-- Server version: 8.4.3
-- PHP Version: 8.1.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `inventaris_lab`
--

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id_barang` int NOT NULL,
  `kode_barang` varchar(20) NOT NULL,
  `nama_barang` varchar(150) NOT NULL,
  `id_lab` int NOT NULL,
  `id_kategori` int NOT NULL,
  `jumlah` int NOT NULL DEFAULT '0',
  `kondisi` enum('Baik','Rusak Ringan','Rusak Berat') NOT NULL DEFAULT 'Baik',
  `keterangan` text,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `barang`
--

INSERT INTO `barang` (`id_barang`, `kode_barang`, `nama_barang`, `id_lab`, `id_kategori`, `jumlah`, `kondisi`, `keterangan`, `updated_at`) VALUES
(1, 'KMJ-001', 'Router Mikrotik RB951Ui', 1, 2, 15, 'Baik', 'Digunakan untuk praktikum jaringan dasar', '2026-12-12 02:21:51'),
(2, 'KMJ-002', 'Switch Manageable Cisco 24 Port', 1, 2, 4, 'Baik', 'Terpasang di rak server', '2026-12-12 02:21:51'),
(3, 'SIP-001', 'PC Desktop Praktikum Core i5', 2, 1, 30, 'Baik', 'Terinstal XAMPP dan VS Code', '2026-12-12 02:21:51'),
(4, 'SIP-002', 'Proyektor Epson EB-X500', 2, 3, 1, 'Rusak Ringan', 'Lampu agak redup', '2026-12-12 02:21:51'),
(6, 'KMJ-003', 'Access Point Ubiquiti UniFi AP AC Lite', 1, 2, 6, 'Baik', 'Digunakan untuk praktikum jaringan nirkabel (WLAN)', '2026-12-12 10:16:39'),
(7, 'KMJ-004', 'Tang Crimping RJ45 & LAN Tester Set', 1, 2, 12, 'Baik', 'Disimpan di lemari alat praktikum kabel UTP', '2026-12-12 10:16:39'),
(8, 'KMJ-005', 'PC Server Praktikum Linux Debian', 1, 1, 2, 'Baik', 'Untuk simulasi DNS, Web Server, dan DHCP Server', '2026-12-12 10:16:39'),
(9, 'KMJ-006', 'Kabel Patch Cord UTP Cat6 2 Meter', 1, 2, 25, 'Rusak Ringan', 'Beberapa klip pengunci konektor RJ45 patah', '2026-12-12 10:16:39'),
(10, 'SIP-003', 'Monitor LED Dell 24 Inch Full HD', 2, 1, 30, 'Baik', 'Terpasang pada setiap meja praktikum mahasiswa', '2026-12-12 10:16:39'),
(11, 'SIP-004', 'Meja Komputer Praktikum Dual-Seat', 2, 4, 15, 'Baik', 'Kapasitas 2 mahasiswa per meja', '2026-12-12 10:16:39'),
(12, 'SIP-005', 'UPS APC Back-UPS 650VA', 2, 1, 10, 'Rusak Ringan', 'Baterai pada 2 unit mulai lemah, perlu penggantian', '2026-12-12 10:16:39'),
(13, 'SIP-006', 'Smart TV LG 55 Inch 4K UHD', 2, 3, 1, 'Baik', 'Media presentasi dosen dan demo proyek mahasiswa', '2026-12-12 10:16:39'),
(14, 'BEP-001', 'Kit Arduino Uno R3 & Breadboard Starter', 3, 5, 20, 'Baik', 'Lengkap dengan kabel jumper, LED, dan resistor', '2026-12-12 10:16:39'),
(15, 'BEP-002', 'Multimeter Digital Sanwa CD800a', 3, 5, 10, 'Baik', 'Alat ukur tegangan, arus, dan hambatan rangkaian', '2026-12-12 10:16:39'),
(16, 'BEP-003', 'Osiloskop Digital Rigol DS1054Z', 3, 5, 3, 'Baik', '4 Channel 50MHz untuk analisis sinyal elektronika', '2026-12-12 10:16:39'),
(17, 'BEP-004', 'Soldering Station Dekko 936 + Timah', 3, 5, 8, 'Rusak Ringan', '1 unit mata solder aus, perlu diganti', '2026-12-12 10:16:39'),
(18, 'BEP-005', 'Modul ESP32 WiFi + Paket Sensor IoT', 3, 5, 15, 'Baik', 'Berisi sensor DHT22, ultrasonik HC-SR04, dan relay', '2026-12-12 10:16:39'),
(19, 'BEP-006', 'Power Supply DC Variabel 30V 5A', 3, 5, 2, 'Rusak Berat', 'Sekring putus dan layar penunjuk voltase mati total', '2026-12-12 10:16:39');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int NOT NULL,
  `nama_kategori` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`) VALUES
(1, 'Komputer & PC'),
(2, 'Perangkat Jaringan'),
(3, 'Proyektor & Multimedia'),
(4, 'Furnitur Lab'),
(5, 'Elektronika & IoT');

-- --------------------------------------------------------

--
-- Table structure for table `laboratorium`
--

CREATE TABLE `laboratorium` (
  `id_lab` int NOT NULL,
  `kode_lab` varchar(10) NOT NULL,
  `nama_lab` varchar(100) NOT NULL,
  `lokasi` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `laboratorium`
--

INSERT INTO `laboratorium` (`id_lab`, `kode_lab`, `nama_lab`, `lokasi`) VALUES
(1, 'KOMJAR', 'Laboratorium Komputasi dan Jaringan Komputer', 'Gedung Lab Eksakta Lt. 3'),
(2, 'SIP', 'Laboratorium Sistem Informasi Pendidikan', 'Gedung Lab Eksakta Lt. 3'),
(3, 'BEP', 'Laboratorium Bengkel Elektronika Pendidikan', 'Gedung Lab Eksakta Lt. 2');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `jabatan` varchar(50) NOT NULL DEFAULT 'Asisten Lab'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `password`, `nama_lengkap`, `jabatan`) VALUES
(1, 'aslab', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Asisten Laboratorium PIF', 'Asisten Lab');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id_barang`),
  ADD UNIQUE KEY `kode_barang` (`kode_barang`),
  ADD KEY `id_lab` (`id_lab`),
  ADD KEY `id_kategori` (`id_kategori`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `laboratorium`
--
ALTER TABLE `laboratorium`
  ADD PRIMARY KEY (`id_lab`),
  ADD UNIQUE KEY `kode_lab` (`kode_lab`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `id_barang` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `laboratorium`
--
ALTER TABLE `laboratorium`
  MODIFY `id_lab` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `barang`
--
ALTER TABLE `barang`
  ADD CONSTRAINT `barang_ibfk_1` FOREIGN KEY (`id_lab`) REFERENCES `laboratorium` (`id_lab`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `barang_ibfk_2` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
