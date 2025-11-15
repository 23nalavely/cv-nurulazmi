-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 14, 2025 at 03:59 AM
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
-- Database: `cvnurul`
--

-- --------------------------------------------------------

--
-- Table structure for table `biodata`
--

CREATE TABLE `biodata` (
  `id` int NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `ttl` varchar(100) DEFAULT NULL,
  `alamat` text,
  `email` varchar(100) DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `deskripsi` text,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `biodata`
--

INSERT INTO `biodata` (`id`, `nama`, `ttl`, `alamat`, `email`, `telepon`, `deskripsi`, `foto`) VALUES
(1, 'Nurul Azmi Muharom', 'Sukabumi, 12 Agustus 2004', 'Jl. Merpati No. 45, Sukabumi', 'nurulazmi@gmail.com', '081234567890', 'Saya adalah lulusan jurusan Teknik Informatika yang memiliki minat dan fokus di bidang Cyber Security. \r\n  Selama masa studi, saya aktif dalam berbagai kegiatan organisasi dan mengikuti program magang yang memperkuat \r\n  kemampuan teknis serta kerja sama tim. Saya memiliki semangat belajar yang tinggi, tangguh dalam menghadapi tantangan, \r\n  dan berkomitmen untuk terus mengembangkan keahlian di bidang keamanan siber.', 'foto.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `keahlian`
--

CREATE TABLE `keahlian` (
  `id` int NOT NULL,
  `nama_keahlian` varchar(100) DEFAULT NULL,
  `tingkat` varchar(50) DEFAULT NULL,
  `biodata_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `keahlian`
--

INSERT INTO `keahlian` (`id`, `nama_keahlian`, `tingkat`, `biodata_id`) VALUES
(1, 'HTML, CSS, PHP', 'Mahir', 1),
(2, 'Python', 'Mahir', 1),
(3, 'JavaScript & Framework', 'Menengah', 1),
(4, 'Cloud Security', 'Menengah', 1),
(5, 'Vulnerability Assessment & Threat Analysis', 'Menengah', 1),
(6, 'Linux Server', 'Menengah', 1),
(7, 'Network Security', 'Menengah', 1);

-- --------------------------------------------------------

--
-- Table structure for table `pendidikan`
--

CREATE TABLE `pendidikan` (
  `id` int NOT NULL,
  `jenjang` varchar(50) DEFAULT NULL,
  `institusi` varchar(100) DEFAULT NULL,
  `tahun_mulai` year DEFAULT NULL,
  `tahun_selesai` year DEFAULT NULL,
  `keterangan` text,
  `biodata_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pendidikan`
--

INSERT INTO `pendidikan` (`id`, `jenjang`, `institusi`, `tahun_mulai`, `tahun_selesai`, `keterangan`, `biodata_id`) VALUES
(1, 'SMA', 'SMAN 4 Sukabumi', '2020', '2023', 'Jurusan IPA', 1),
(2, 'Sarjana', 'Universitas Muhammadiyah Sukabumi', '2023', '2027', 'Program Studi Teknik Informatika', 1);

-- --------------------------------------------------------

--
-- Table structure for table `pengalaman`
--

CREATE TABLE `pengalaman` (
  `id` int NOT NULL,
  `posisi` varchar(100) DEFAULT NULL,
  `instansi` varchar(100) DEFAULT NULL,
  `tahun_mulai` year DEFAULT NULL,
  `tahun_selesai` year DEFAULT NULL,
  `deskripsi` text,
  `biodata_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengalaman`
--

INSERT INTO `pengalaman` (`id`, `posisi`, `instansi`, `tahun_mulai`, `tahun_selesai`, `deskripsi`, `biodata_id`) VALUES
(1, 'Sekretaris Himpunan Mahasiswa Teknik Informatika', 'Universitas Muhammadiyah Sukabumi', '2023', '2025', 'Mengelola arsip digital himpunan, menerapkan sistem penyimpanan dokumen berbasis cloud, serta menjaga keamanan data administrasi organisasi.', 1),
(2, 'Anggota Keamanan Siber', 'Komunitas IT Campus', '2023', '2026', 'Berpartisipasi dalam pelatihan keamanan jaringan dan analisis serangan siber.', 1),
(3, 'Magang Security Engineer', 'Google Indonesia', '2024', '2024', 'Berpartisipasi dalam proyek pengujian keamanan aplikasi, implementasi enkripsi data, serta penguatan sistem autentikasi pengguna untuk meningkatkan keamanan layanan internal.', 1),
(4, 'Magang Security Engineer', 'Microsoft Asia', '2025', '2025', 'Berpartisipasi dalam pengujian keamanan aplikasi cloud, implementasi kebijakan keamanan data, serta optimasi sistem autentikasi untuk layanan Azure.', 1);

-- --------------------------------------------------------

--
-- Table structure for table `portofolio`
--

CREATE TABLE `portofolio` (
  `id` int NOT NULL,
  `judul` varchar(100) DEFAULT NULL,
  `deskripsi` text,
  `link` varchar(255) DEFAULT NULL,
  `biodata_id` int DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `portofolio`
--

INSERT INTO `portofolio` (`id`, `judul`, `deskripsi`, `link`, `biodata_id`, `gambar`) VALUES
(1, 'Website CV Pribadi', 'Website interaktif bertema cyber security yang menampilkan profil, pengalaman, dan keahlian di bidang keamanan siber. Dibangun menggunakan HTML, CSS, dan PHP dengan gaya dark mode dan efek animasi modern.', 'https://github.com/nurulazmi/cv-cyber', 1, 'project1.jpg'),
(2, 'Sistem Deteksi Serangan Jaringan', 'Proyek simulasi untuk menganalisis dan mendeteksi aktivitas mencurigakan pada jaringan menggunakan Wireshark dan Python. Fokus pada identifikasi serangan DoS dan scanning port.', 'https://github.com/nurulazmi/network-defense', 1, 'project2.jpeg'),
(3, 'Network Monitoring Dashboard', 'Aplikasi berbasis web untuk memantau aktivitas jaringan menggunakan integrasi dengan Wireshark API. Menampilkan data lalu lintas jaringan secara real-time dengan visualisasi interaktif.', 'https://github.com/nurulazmi/netwatch', 1, 'project3.jpeg'),
(4, 'Phishing Detection Web', 'Proyek riset kecil untuk mendeteksi dan memblokir URL berpotensi phishing menggunakan algoritma sederhana berbasis Python dan database blacklist URL.', 'https://github.com/nurulazmi/phishguard', 1, 'project4.jpeg'),
(5, 'Cloud Security Audit Tool', 'Alat sederhana untuk menganalisis keamanan konfigurasi cloud (Google Cloud & Azure), berfokus pada manajemen izin akses dan proteksi data.', 'https://github.com/nurulazmi/cloud-audit', 1, 'project5.jpeg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `biodata`
--
ALTER TABLE `biodata`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `keahlian`
--
ALTER TABLE `keahlian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_keahlian_biodata` (`biodata_id`);

--
-- Indexes for table `pendidikan`
--
ALTER TABLE `pendidikan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pendidikan_biodata` (`biodata_id`);

--
-- Indexes for table `pengalaman`
--
ALTER TABLE `pengalaman`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pengalaman_biodata` (`biodata_id`);

--
-- Indexes for table `portofolio`
--
ALTER TABLE `portofolio`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_portofolio_biodata` (`biodata_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `biodata`
--
ALTER TABLE `biodata`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `keahlian`
--
ALTER TABLE `keahlian`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `pendidikan`
--
ALTER TABLE `pendidikan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pengalaman`
--
ALTER TABLE `pengalaman`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `portofolio`
--
ALTER TABLE `portofolio`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `keahlian`
--
ALTER TABLE `keahlian`
  ADD CONSTRAINT `fk_keahlian_biodata` FOREIGN KEY (`biodata_id`) REFERENCES `biodata` (`id`);

--
-- Constraints for table `pendidikan`
--
ALTER TABLE `pendidikan`
  ADD CONSTRAINT `fk_pendidikan_biodata` FOREIGN KEY (`biodata_id`) REFERENCES `biodata` (`id`);

--
-- Constraints for table `pengalaman`
--
ALTER TABLE `pengalaman`
  ADD CONSTRAINT `fk_pengalaman_biodata` FOREIGN KEY (`biodata_id`) REFERENCES `biodata` (`id`);

--
-- Constraints for table `portofolio`
--
ALTER TABLE `portofolio`
  ADD CONSTRAINT `fk_portofolio_biodata` FOREIGN KEY (`biodata_id`) REFERENCES `biodata` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
