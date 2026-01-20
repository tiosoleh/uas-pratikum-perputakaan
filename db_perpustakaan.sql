-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 20, 2026 at 03:25 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_perpustakaan`
--

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id` int NOT NULL,
  `kode_buku` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `judul` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `pengarang` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `penerbit` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `tahun` year NOT NULL,
  `kategori_id` int DEFAULT NULL,
  `stok` int NOT NULL DEFAULT '0',
  `foto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id`, `kode_buku`, `judul`, `pengarang`, `penerbit`, `tahun`, `kategori_id`, `stok`, `foto`) VALUES
(22, 'TI001', 'Pengantar Teknologi Informasi', 'Brian Sebastian Salim', 'PT. Sonpedia Publishing Indonesia', 2025, 1, 11, 'buku_696c799826e6b.jpg'),
(23, 'TK001', 'Pengantar Teknik Industri', 'Julianus Hutabarat', 'Media Nusa Creative (MNC Publishing)', 2022, 2, 4, 'buku_696c7a3a814d2.jpg'),
(24, 'EB001', 'Buku Ajar Pengantar Ilmu Ekonomi Teori dan Aplikasi', 'Tjare Anugerah Tjambolang', 'Nas Media Pustaka', 2023, 3, 3, 'buku_696c7abd39f35.jpg'),
(25, 'HK001', 'Dasar-Dasar Hukum Pidana Indonesia : Pasca Berlakunya KUHP Nasional', 'Arianus Harefa, S.H.,M.H.', 'CV Jejak (Jejak Publisher)', 2023, 4, 6, 'buku_696c7b34e29ed.jpg'),
(26, 'PD001', 'Model Pembelajaran Pendidikan Karakter Di Sekolah Dasar', 'Mohamad Syarif Sumantri', 'Deepublish', 2022, 5, 7, 'buku_696c7b940c6e9.jpg'),
(27, 'IS001', 'Sosiologi: Suatu Pengenalan Ringkas', 'Agus Rianto, S.Sos, M.Si.', 'Penerbit K-Media', 2024, 6, 8, 'buku_696c7cbd00e64.jpg'),
(28, 'BS001', 'Linguistik Umum', 'Muhammad Iqbal, Azwardi, Rostina Taib', 'Syiah Kuala University Press', 2017, 7, 9, 'buku_696c7d2f562e1.jpg'),
(29, 'MS001', 'Kalkulus', 'Koko Martono', 'Erlangga', 2017, 8, 5, 'buku_696c7dab86ae2.jpg'),
(30, 'RF001', 'Pamor Bahasa Indonesia', 'Liliana Muliastuti', 'PT. RajaGrafindo Persada - Rajawali Pers', 2024, 9, 3, 'buku_696c7e2f58e8e.png');

-- --------------------------------------------------------

--
-- Table structure for table `denda`
--

CREATE TABLE `denda` (
  `id` int NOT NULL,
  `peminjaman_id` int NOT NULL,
  `hari_telat` int DEFAULT '0',
  `total_denda` int DEFAULT '0',
  `status` enum('dibayar') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'dibayar'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `denda`
--

INSERT INTO `denda` (`id`, `peminjaman_id`, `hari_telat`, `total_denda`, `status`) VALUES
(8, 41, 10, 10000, 'dibayar');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id` int NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id`, `nama_kategori`, `created_at`) VALUES
(1, 'Teknologi Informasi', '2025-12-31 01:36:41'),
(2, 'Teknik', '2025-12-31 01:36:41'),
(3, 'Ekonomi & Bisnis', '2025-12-31 01:36:41'),
(4, 'Hukum', '2025-12-31 01:36:41'),
(5, 'Pendidikan', '2025-12-31 01:36:41'),
(6, 'Ilmu Sosial', '2025-12-31 01:36:41'),
(7, 'Bahasa & Sastra', '2025-12-31 01:36:41'),
(8, 'Matematika & Sains', '2025-12-31 01:36:41'),
(9, 'Referensi', '2025-12-31 01:36:41');

-- --------------------------------------------------------

--
-- Table structure for table `peminjaman`
--

CREATE TABLE `peminjaman` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `buku_id` int NOT NULL,
  `tanggal_pinjam` date DEFAULT NULL,
  `tanggal_jadwal` date DEFAULT NULL,
  `jam_jadwal` time DEFAULT NULL,
  `petugas_id` int DEFAULT NULL,
  `tanggal_jatuh_tempo` date DEFAULT NULL,
  `tanggal_kembali` date DEFAULT NULL,
  `status` enum('menunggu','dijadwalkan','dipinjam','terlambat','dikembalikan','ditolak') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `peminjaman`
--

INSERT INTO `peminjaman` (`id`, `user_id`, `buku_id`, `tanggal_pinjam`, `tanggal_jadwal`, `jam_jadwal`, `petugas_id`, `tanggal_jatuh_tempo`, `tanggal_kembali`, `status`) VALUES
(40, 6, 29, '2026-01-20', '2026-01-20', '10:00:00', 4, '2026-01-27', '2026-01-18', 'dikembalikan'),
(41, 6, 24, '2026-01-01', '2026-01-01', '14:00:00', 4, '2026-01-08', '2026-01-18', 'dikembalikan');

-- --------------------------------------------------------

--
-- Table structure for table `pengaturan`
--

CREATE TABLE `pengaturan` (
  `id` int NOT NULL,
  `nama_pengaturan` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `nilai` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengaturan`
--

INSERT INTO `pengaturan` (`id`, `nama_pengaturan`, `nilai`) VALUES
(1, 'lama_pinjam_hari', '7'),
(2, 'denda_per_hari', '1000');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `npm` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `username_petugas` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nama` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `role` enum('mahasiswa','petugas') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `status` enum('aktif','nonaktif') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'aktif',
  `alamat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `whatsapp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `npm`, `username_petugas`, `nama`, `password`, `role`, `status`, `alamat`, `whatsapp`) VALUES
(2, '20241310006', NULL, 'Amirudin', '39f55dd65ead9c938fa93a765983bff0', 'mahasiswa', 'aktif', 'Jln. Mekar Sari RT 05/16 Kelurahan Mekar Sari Kecamatan Kiaracondong', '085865086509'),
(4, NULL, 'petugas1', 'Petugas Perpustakaan', '202cb962ac59075b964b07152d234b70', 'petugas', 'aktif', NULL, NULL),
(5, '20241310027', NULL, 'raffi', '202cb962ac59075b964b07152d234b70', 'mahasiswa', 'aktif', '', ''),
(6, '20241310030', NULL, 'tio kati', '202cb962ac59075b964b07152d234b70', 'mahasiswa', 'aktif', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_buku_kategori` (`kategori_id`);

--
-- Indexes for table `denda`
--
ALTER TABLE `denda`
  ADD PRIMARY KEY (`id`),
  ADD KEY `peminjaman_id` (`peminjaman_id`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_user` (`user_id`),
  ADD KEY `fk_buku` (`buku_id`);

--
-- Indexes for table `pengaturan`
--
ALTER TABLE `pengaturan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nama_pengaturan` (`nama_pengaturan`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `npm` (`npm`),
  ADD UNIQUE KEY `username_petugas` (`username_petugas`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `denda`
--
ALTER TABLE `denda`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `peminjaman`
--
ALTER TABLE `peminjaman`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `pengaturan`
--
ALTER TABLE `pengaturan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `buku`
--
ALTER TABLE `buku`
  ADD CONSTRAINT `fk_buku_kategori` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`);

--
-- Constraints for table `denda`
--
ALTER TABLE `denda`
  ADD CONSTRAINT `denda_ibfk_1` FOREIGN KEY (`peminjaman_id`) REFERENCES `peminjaman` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD CONSTRAINT `fk_buku` FOREIGN KEY (`buku_id`) REFERENCES `buku` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
