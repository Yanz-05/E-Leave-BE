-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for primadb
CREATE DATABASE IF NOT EXISTS `primadb` /*!40100 DEFAULT CHARACTER SET armscii8 COLLATE armscii8_bin */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `primadb`;

-- Dumping structure for table primadb.absensi
CREATE TABLE IF NOT EXISTS `absensi` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `karyawan_id` bigint unsigned NOT NULL,
  `tanggal` date NOT NULL,
  `kategori_absensi_id` bigint unsigned NOT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `alasan_ditolak` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rekap_absen_id` bigint unsigned DEFAULT NULL,
  `status` enum('Pending','Disetujui','Ditolak') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `verified_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `absensi_karyawan_id_foreign` (`karyawan_id`),
  KEY `absensi_kategori_absensi_id_foreign` (`kategori_absensi_id`),
  KEY `absensi_verified_by_foreign` (`verified_by`),
  KEY `absensi_rekap_absen_id_foreign` (`rekap_absen_id`),
  CONSTRAINT `absensi_karyawan_id_foreign` FOREIGN KEY (`karyawan_id`) REFERENCES `karyawan` (`id`) ON DELETE CASCADE,
  CONSTRAINT `absensi_kategori_absensi_id_foreign` FOREIGN KEY (`kategori_absensi_id`) REFERENCES `kategori_absensi` (`id`),
  CONSTRAINT `absensi_rekap_absen_id_foreign` FOREIGN KEY (`rekap_absen_id`) REFERENCES `rekap_absen` (`id`) ON DELETE CASCADE,
  CONSTRAINT `absensi_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `admin` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.absensi: ~4 rows (approximately)
REPLACE INTO `absensi` (`id`, `karyawan_id`, `tanggal`, `kategori_absensi_id`, `keterangan`, `alasan_ditolak`, `rekap_absen_id`, `status`, `verified_by`, `created_at`, `updated_at`) VALUES
	(2, 8, '2025-12-24', 5, 'Mengambil jatah cuti', NULL, NULL, 'Disetujui', NULL, '2025-12-31 01:35:54', '2025-12-31 01:37:55'),
	(3, 8, '2025-12-17', 3, 'radang', NULL, NULL, 'Disetujui', NULL, '2025-12-31 01:36:23', '2025-12-31 01:38:14'),
	(4, 8, '2025-12-17', 3, 'radang', 'Alasan ditolak', NULL, 'Ditolak', NULL, '2025-12-31 01:36:24', '2025-12-31 01:37:44'),
	(5, 8, '2025-12-03', 2, 'DA', NULL, NULL, 'Pending', NULL, '2025-12-31 01:37:01', '2025-12-31 01:37:01');

-- Dumping structure for table primadb.admin
CREATE TABLE IF NOT EXISTS `admin` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admin_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.admin: ~1 rows (approximately)
REPLACE INTO `admin` (`id`, `nama`, `username`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Admin', 'admin', '$2y$12$k3P7SeVWAEo9BsH3AVbrdeTSdQRrG5BWs62m2cxCYzgHvJJaTVXUO', NULL, '2025-11-27 23:54:23', '2025-11-27 23:54:23');

-- Dumping structure for table primadb.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.cache: ~1 rows (approximately)
REPLACE INTO `cache` (`key`, `value`, `expiration`) VALUES
	('laravel_cache_departments_list', 'a:4:{i:0;s:13:"Web Developer";i:1;s:17:"Android Developer";i:2;s:13:"Desain Grafis";i:3;s:7:"Finance";}', 1767173556);

-- Dumping structure for table primadb.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.cache_locks: ~0 rows (approximately)

-- Dumping structure for table primadb.divisi
CREATE TABLE IF NOT EXISTS `divisi` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_divisi` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `divisi_slug_unique` (`slug`),
  KEY `divisi_created_by_foreign` (`created_by`),
  CONSTRAINT `divisi_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `admin` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.divisi: ~5 rows (approximately)
REPLACE INTO `divisi` (`id`, `nama_divisi`, `slug`, `status`, `created_at`, `updated_at`, `created_by`) VALUES
	(1, 'Web Development', 'web-development', 1, '2025-11-27 23:54:23', '2025-11-27 23:54:23', 1),
	(2, 'Finance', 'finance', 1, '2025-11-27 23:54:23', '2025-11-27 23:54:23', 1),
	(3, 'Mobile Development', 'mobile-development', 1, '2025-11-27 23:54:23', '2025-11-27 23:54:23', 1),
	(4, 'UI/UX', 'ui-ux', 1, '2025-11-27 23:54:23', '2025-11-27 23:54:23', 1),
	(5, 'Human Resource', 'h-r', 1, '2025-11-27 23:54:23', '2025-11-27 23:54:23', 1);

-- Dumping structure for table primadb.dokumen_karyawan
CREATE TABLE IF NOT EXISTS `dokumen_karyawan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `karyawan_id` bigint NOT NULL,
  `nama_dokumen` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.dokumen_karyawan: ~12 rows (approximately)
REPLACE INTO `dokumen_karyawan` (`id`, `karyawan_id`, `nama_dokumen`, `file`, `created_at`, `updated_at`) VALUES
	(1, 5, 'Cv', 'dokumen_karyawan/5/Wv1JxEgSFfkYNWmFCzYSO5VaGH5sjiBUGpD45zTw.jpg', '2025-12-14 05:49:29', '2025-12-14 05:49:29'),
	(2, 5, 'Ijazah', 'dokumen_karyawan/5/V92KO0jZp2fQ9FJ0vVwYDkab8z44rurH6qHSD8cO.png', '2025-12-14 05:49:29', '2025-12-14 05:49:29'),
	(3, 5, 'Ktp', 'dokumen_karyawan/5/BwZwLM7x1q7EVcPPat5H4S7NCegpKIX4M5lFt8p4.jpg', '2025-12-14 05:49:29', '2025-12-14 05:49:29'),
	(4, 5, 'Skck', 'dokumen_karyawan/5/S7TEhFXtJnBQ6ZA24ged2Q3GOhifrnCFeyTJxTTC.jpg', '2025-12-14 05:49:29', '2025-12-14 05:49:29'),
	(5, 7, 'Cv', 'dokumen_karyawan/7/lrK46oi9P77Kb7I79iCgZF6EWYegDaIiztiGIB3W.png', '2025-12-26 19:42:28', '2025-12-26 19:42:28'),
	(6, 7, 'Ijazah', 'dokumen_karyawan/7/MicJIiMAvOleDASVqslxxNJLuZXa92p91GLndQyq.png', '2025-12-26 19:42:28', '2025-12-26 19:42:28'),
	(7, 7, 'Ktp', 'dokumen_karyawan/7/ARvwOfYQKZB4ejehbneAc8TnZ2lutzV4ZsfcB9Dc.png', '2025-12-26 19:42:28', '2025-12-26 19:42:28'),
	(8, 7, 'Skck', 'dokumen_karyawan/7/2k4NSDr1CfCSXdHDqJFCOjKl6KlOFo2k0Owppcda.png', '2025-12-26 19:42:28', '2025-12-26 19:42:28'),
	(9, 8, 'Cv', 'dokumen_karyawan/8/po8gknHnLYrATLtqRZoGdRQSQmjkWWXDLMsAOOlN.png', '2025-12-31 01:32:35', '2025-12-31 01:32:35'),
	(10, 8, 'Ijazah', 'dokumen_karyawan/8/flaxuWWjIFYf9NI24lo2ExHfta1452rE92z3cHCc.png', '2025-12-31 01:32:35', '2025-12-31 01:32:35'),
	(11, 8, 'Ktp', 'dokumen_karyawan/8/sT7XySUUadLz9uuNoVm3xOqyW9qrRKOvBZxA6Pi9.png', '2025-12-31 01:32:35', '2025-12-31 01:32:35'),
	(12, 8, 'Skck', 'dokumen_karyawan/8/ceAEMB8qGXo5xGMjSKg1MyNnSHLyb5uHi3bcrS2w.png', '2025-12-31 01:32:35', '2025-12-31 01:32:35');

-- Dumping structure for table primadb.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table primadb.hari_libur
CREATE TABLE IF NOT EXISTS `hari_libur` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tanggal` date NOT NULL,
  `keterangan` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `hari_libur_created_by_foreign` (`created_by`),
  CONSTRAINT `hari_libur_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `admin` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.hari_libur: ~16 rows (approximately)
REPLACE INTO `hari_libur` (`id`, `tanggal`, `keterangan`, `created_by`, `created_at`, `updated_at`) VALUES
	(1, '2025-12-25', 'Hari Raya Natal', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(2, '2025-09-05', 'Maulid Nabi Muhammad SAW', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(3, '2025-08-17', 'Hari Proklamasi Kemerdekaan RI', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(4, '2025-06-27', 'Tahun Baru Islam 1447 Hijriyah', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(5, '2025-06-07', 'Hari Raya Idul Adha 1446 Hijriyah', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(6, '2025-06-01', 'Hari Lahirnya Pancasila', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(7, '2025-05-29', 'Kenaikan Isa Al Masih', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(8, '2025-05-12', 'Hari Raya Waisak 2569', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(9, '2025-05-01', 'Hari Buruh Internasional', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(10, '2025-04-18', 'Wafat Isa Al Masih', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(11, '2025-04-01', 'Hari Raya Idul Fitri 1446 Hijriyah', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(12, '2025-03-31', 'Hari Raya Idul Fitri 1446 Hijriyah', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(13, '2025-03-29', 'Hari Raya Nyepi', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(14, '2025-01-29', 'Tahun Baru Imlek 2576 Kongzili', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(15, '2025-01-27', 'Isra Mikraj Nabi Muhammad SAW', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24'),
	(16, '2025-01-01', 'Tahun Baru Masehi', 1, '2025-11-27 23:54:24', '2025-11-27 23:54:24');

-- Dumping structure for table primadb.jabatan
CREATE TABLE IF NOT EXISTS `jabatan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_jabatan` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `divisi_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jabatan_created_by_foreign` (`created_by`),
  KEY `jabatan_divisi_id_foreign` (`divisi_id`),
  CONSTRAINT `jabatan_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `admin` (`id`),
  CONSTRAINT `jabatan_divisi_id_foreign` FOREIGN KEY (`divisi_id`) REFERENCES `divisi` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.jabatan: ~4 rows (approximately)
REPLACE INTO `jabatan` (`id`, `nama_jabatan`, `status`, `created_by`, `created_at`, `updated_at`, `divisi_id`) VALUES
	(1, 'Web Developer', 1, 1, '2025-11-27 23:54:23', '2025-11-27 23:54:23', 1),
	(2, 'Android Developer', 1, 1, '2025-11-27 23:54:23', '2025-11-27 23:54:23', 1),
	(3, 'Desain Grafis', 1, 1, '2025-11-27 23:54:23', '2025-11-27 23:54:23', 1),
	(4, 'Finance', 1, 1, '2025-11-27 23:54:23', '2025-11-27 23:54:23', 1);

-- Dumping structure for table primadb.jam_kerja
CREATE TABLE IF NOT EXISTS `jam_kerja` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_jam_kerja` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jam_masuk` time NOT NULL,
  `jam_pulang` time NOT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.jam_kerja: ~3 rows (approximately)
REPLACE INTO `jam_kerja` (`id`, `nama_jam_kerja`, `jam_masuk`, `jam_pulang`, `created_by`, `created_at`, `updated_at`) VALUES
	(1, 'Pagi', '09:00:00', '17:00:00', 1, '2025-11-27 23:54:23', '2025-11-27 23:54:23'),
	(2, 'Siang', '13:00:00', '21:00:00', 1, '2025-11-27 23:54:23', '2025-11-27 23:54:23'),
	(3, 'Malam', '21:00:00', '05:00:00', 1, '2025-11-27 23:54:23', '2025-11-27 23:54:23');

-- Dumping structure for table primadb.jam_kerja_karyawan
CREATE TABLE IF NOT EXISTS `jam_kerja_karyawan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `karyawan_id` bigint unsigned NOT NULL,
  `jam_kerja_id` bigint unsigned NOT NULL,
  `tanggal` date NOT NULL,
  `jam_masuk` time NOT NULL,
  `jam_pulang` time NOT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `jam_kerja_karyawan_karyawan_id_foreign` (`karyawan_id`),
  KEY `jam_kerja_karyawan_jam_kerja_id_foreign` (`jam_kerja_id`),
  CONSTRAINT `jam_kerja_karyawan_jam_kerja_id_foreign` FOREIGN KEY (`jam_kerja_id`) REFERENCES `jam_kerja` (`id`) ON DELETE CASCADE,
  CONSTRAINT `jam_kerja_karyawan_karyawan_id_foreign` FOREIGN KEY (`karyawan_id`) REFERENCES `karyawan` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.jam_kerja_karyawan: ~0 rows (approximately)

-- Dumping structure for table primadb.karyawan
CREATE TABLE IF NOT EXISTS `karyawan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `office_id` bigint unsigned DEFAULT NULL,
  `jabatan_id` bigint unsigned NOT NULL,
  `nip` char(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `jam_kerja_id` bigint NOT NULL,
  `nama_karyawan` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tmp_lahir` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_lahir` date NOT NULL,
  `jk` enum('L','P') COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_masuk` date NOT NULL,
  `foto` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_hp` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `manager` bigint DEFAULT NULL,
  `created_by` bigint unsigned NOT NULL,
  `status` enum('Aktif','Resign','Cuti') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Aktif',
  `pendidikan_terkhir` enum('SD/MI','SMP/MTs','SMA/SMK/MA','D1/Diploma 1','D2/Diploma 2','D3/Diploma 3','S1/Sarjana','S2/Magister','S3/Doktor') COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `karyawan_nip_unique` (`nip`),
  KEY `karyawan_jabatan_id_foreign` (`jabatan_id`),
  KEY `karyawan_created_by_foreign` (`created_by`),
  CONSTRAINT `karyawan_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `admin` (`id`),
  CONSTRAINT `karyawan_jabatan_id_foreign` FOREIGN KEY (`jabatan_id`) REFERENCES `jabatan` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.karyawan: ~2 rows (approximately)
REPLACE INTO `karyawan` (`id`, `office_id`, `jabatan_id`, `nip`, `user_id`, `jam_kerja_id`, `nama_karyawan`, `tmp_lahir`, `tgl_lahir`, `jk`, `tgl_masuk`, `foto`, `email`, `no_hp`, `manager`, `created_by`, `status`, `pendidikan_terkhir`, `alamat`, `created_at`, `updated_at`) VALUES
	(7, NULL, 1, '20251201', 17, 1, 'Suroso', 'Bogor', '2001-12-01', 'L', '2025-12-27', NULL, 'suroso@gmail.com', '00990871236', 1, 1, 'Aktif', 'S1/Sarjana', 'suroso@gmail.com', '2025-12-26 19:42:27', '2025-12-26 19:42:27'),
	(8, NULL, 1, '13917099', 27, 1, 'amboy', 'Cianjur', '2025-12-31', 'L', '2025-12-31', NULL, 'amboy@gmail.com', '2421424141', 7, 1, 'Aktif', 'S2/Magister', 'smakzi', '2025-12-31 01:32:34', '2025-12-31 01:32:34');

-- Dumping structure for table primadb.kategori_absensi
CREATE TABLE IF NOT EXISTS `kategori_absensi` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `kode` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `jenis` enum('Presensi','Absensi') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kategori_absensi_kode_unique` (`kode`),
  KEY `kategori_absensi_created_by_foreign` (`created_by`),
  CONSTRAINT `kategori_absensi_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `admin` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.kategori_absensi: ~8 rows (approximately)
REPLACE INTO `kategori_absensi` (`id`, `kode`, `nama`, `status`, `jenis`, `created_by`, `created_at`, `updated_at`) VALUES
	(1, 'A', 'Hadir', 0, 'Presensi', 1, '2024-02-29 07:55:57', '2024-02-29 07:55:57'),
	(2, 'T', 'Tugas Luar/Remote/WFH', 1, 'Presensi', 1, '2024-02-29 07:55:57', '2024-02-29 07:55:57'),
	(3, 'S', 'Sakit', 1, 'Absensi', 1, '2024-02-29 07:55:57', '2024-02-29 07:55:57'),
	(4, 'I', 'Izin', 1, 'Absensi', 1, '2024-02-29 07:55:57', '2024-02-29 07:55:57'),
	(5, 'C', 'Cuti', 1, 'Absensi', 1, '2024-02-29 07:55:57', '2024-02-29 07:55:57'),
	(6, 'L', 'Libur', 1, 'Absensi', 1, '2024-02-29 07:55:57', '2024-02-29 07:55:57'),
	(7, 'E', 'Gangguan Sistem', 1, 'Absensi', 1, '2024-02-29 07:55:57', '2024-02-29 07:55:57'),
	(8, 'LL', 'Lainnya', 1, 'Absensi', 1, '2024-02-29 07:55:57', '2024-02-29 07:55:57');

-- Dumping structure for table primadb.lembur
CREATE TABLE IF NOT EXISTS `lembur` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `karyawan_id` bigint unsigned NOT NULL,
  `tanggal` date NOT NULL,
  `tanggal_keluar` date NOT NULL,
  `jam_masuk` time NOT NULL,
  `jam_keluar` time DEFAULT NULL,
  `durasi` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('Pending','Disetujui','Ditolak') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alasan_ditolak` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verified_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lembur_karyawan_id_foreign` (`karyawan_id`),
  KEY `lembur_verified_by_foreign` (`verified_by`),
  CONSTRAINT `lembur_karyawan_id_foreign` FOREIGN KEY (`karyawan_id`) REFERENCES `karyawan` (`id`) ON DELETE CASCADE,
  CONSTRAINT `lembur_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `admin` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.lembur: ~0 rows (approximately)

-- Dumping structure for table primadb.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.migrations: ~50 rows (approximately)
REPLACE INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '2014_10_12_000000_create_users_table', 1),
	(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
	(3, '2019_08_19_000000_create_failed_jobs_table', 1),
	(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
	(5, '2024_02_10_094322_create_divisis_table', 1),
	(6, '2024_02_10_094328_create_jabatans_table', 1),
	(7, '2024_02_10_094337_create_karyawans_table', 1),
	(8, '2024_02_10_094354_create_alamat_karyawans_table', 1),
	(9, '2024_02_10_094400_create_dokumen_karyawans_table', 1),
	(10, '2024_02_10_094410_create_presensis_table', 1),
	(11, '2024_02_10_094417_create_lemburs_table', 1),
	(12, '2024_02_10_094424_create_cutis_table', 1),
	(13, '2024_02_10_094431_create_cuti_dokumens_table', 1),
	(14, '2024_02_10_094440_create_gajis_table', 1),
	(15, '2024_02_19_135445_change_column_foto_to_nullable', 1),
	(16, '2024_02_19_143645_create_hari_liburs_table', 1),
	(17, '2024_02_19_143650_create_kantors_table', 1),
	(18, '2024_02_26_170618_modify_presensi_table', 1),
	(19, '2024_02_26_190421_create_settings_table', 1),
	(20, '2024_02_27_151119_modify_presensi_table', 1),
	(21, '2024_02_29_145557_modify_table_presensi', 1),
	(22, '2024_03_01_144753_create_kategori_absensis_table', 1),
	(23, '2024_03_01_144754_create_absensis_table', 1),
	(24, '2024_03_01_232303_rekap_absen_table', 1),
	(25, '2024_05_08_165040_add_column_rekap_absen_id_on_presensi', 1),
	(26, '2024_05_08_165100_add_column_rekap_absen_id_on_absensi', 1),
	(27, '2024_08_07_205411_add_column_alasan_ditolak_on_lembur_table', 1),
	(28, '2024_08_07_210054_add_column_alasan_ditolak_on_absensi_table', 1),
	(29, '2024_08_11_101328_create_jam_kerjas_table', 1),
	(30, '2024_08_11_101332_create_jam_kerja_karyawans_table', 1),
	(31, '2025_07_04_021832_modify_karyawan_table', 1),
	(32, '2025_07_08_062702_add_column_user_id_office_id_and_shift_id', 1),
	(33, '2025_07_10_015828_create_table_user_karyawan', 1),
	(34, '2025_07_10_020129_create_table_divisi', 1),
	(35, '2025_07_10_030918_drop_column_password_in_table_karyawan', 1),
	(36, '2025_07_10_080048_create_table_dokumen_karyawan', 1),
	(37, '2025_07_25_075429_create_cache_table', 1),
	(38, '2025_07_30_031620_add_durasi_to_lembur_table', 1),
	(39, '2025_07_30_065023_add_created_by_to_divisi', 1),
	(40, '2025_07_30_082246_add_divisi_to_table_jabatan', 1),
	(41, '2025_07_31_032519_add_status_to_table_divisi', 1),
	(42, '2025_08_19_034824_add_column_manager_in_table_karyawan', 1),
	(43, '2025_08_21_034351_create_offices_table', 1),
	(44, '2025_08_21_042452_add_column_radius_absen_in_table_office', 1),
	(45, '2025_08_27_092904_change_column_manager_type_data_in_karyawan', 1),
	(46, '2025_09_01_042628_add_office_id_column_in_karyawan', 1),
	(47, '2025_09_06_071617_change_column_status_lembur_type', 1),
	(48, '2025_09_11_042312_change_data_type_lat_long_office', 1),
	(49, '2025_09_23_044602_add_selisih_jam_masuk_presensi', 1),
	(50, '2025_11_28_065758_create_sessions_table', 2);

-- Dumping structure for table primadb.office
CREATE TABLE IF NOT EXISTS `office` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lat` decimal(10,7) DEFAULT NULL,
  `long` decimal(10,7) DEFAULT NULL,
  `radius_absen` int NOT NULL DEFAULT '0' COMMENT 'Radius absensi dalam meter',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.office: ~0 rows (approximately)

-- Dumping structure for table primadb.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.password_reset_tokens: ~0 rows (approximately)

-- Dumping structure for table primadb.pengaturan
CREATE TABLE IF NOT EXISTS `pengaturan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_perusahaan` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lat` double DEFAULT NULL,
  `long` double DEFAULT NULL,
  `radius_absen` int NOT NULL DEFAULT '100',
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jam_masuk` time DEFAULT '09:00:00',
  `jam_pulang` time DEFAULT '17:00:00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.pengaturan: ~1 rows (approximately)
REPLACE INTO `pengaturan` (`id`, `nama_perusahaan`, `alamat`, `lat`, `long`, `radius_absen`, `logo`, `jam_masuk`, `jam_pulang`, `created_at`, `updated_at`) VALUES
	(1, 'CV. Teknologi Adhikarya Prima', 'Bangau Village Regency, Ruko No, RT.04/RW.2, Bojong, Kec. Cianjur, Kabupaten Cianjur, Jawa Barat 43281', -6.805745071499, 107.17591841433, 10, 'logo.png', '09:00:00', '17:00:00', '2025-11-27 23:54:23', '2025-11-27 23:54:23');

-- Dumping structure for table primadb.personal_access_tokens
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.personal_access_tokens: ~6 rows (approximately)
REPLACE INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
	(1, 'App\\Models\\Users', 15, 'auth_token', '89bb26a61a2f950f054755848ac9454b6140edc2d10bf79da48eebb7db195a70', '["*"]', '2025-12-14 06:11:45', NULL, '2025-12-14 06:03:53', '2025-12-14 06:11:45'),
	(2, 'App\\Models\\Users', 17, 'auth_token', '205f06b49084034ae619cecd0d4f6dfa394150abc8eeb9b35f4465757c1c66c8', '["*"]', '2025-12-26 22:32:28', NULL, '2025-12-26 20:38:04', '2025-12-26 22:32:28'),
	(3, 'App\\Models\\Users', 17, 'auth_token', '7e3e9fb16d2bcb72d1a6fe4e92899103388adf696737197f11cd62471efdac6a', '["*"]', '2025-12-31 01:35:03', NULL, '2025-12-31 00:14:54', '2025-12-31 01:35:03'),
	(4, 'App\\Models\\Users', 27, 'auth_token', '699b4f731adcb338c41a3665dfcb21c85f6b517552c1d0535afb22244a57d1ec', '["*"]', '2025-12-31 01:37:11', NULL, '2025-12-31 01:35:15', '2025-12-31 01:37:11'),
	(5, 'App\\Models\\Users', 17, 'auth_token', 'faeee2cfbdb1a6777d3a311edd88cf6ad3d546d13ffefda454b960cf6c06ad89', '["*"]', '2025-12-31 01:38:22', NULL, '2025-12-31 01:37:23', '2025-12-31 01:38:22'),
	(6, 'App\\Models\\Users', 27, 'auth_token', '694fc384b4b75cff4c999f1b35e15b5a79821949692adebf6e9265e46c0d75f7', '["*"]', '2025-12-31 01:38:57', NULL, '2025-12-31 01:38:32', '2025-12-31 01:38:57');

-- Dumping structure for table primadb.presensi
CREATE TABLE IF NOT EXISTS `presensi` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `karyawan_id` bigint unsigned NOT NULL,
  `tanggal` date NOT NULL,
  `jam_masuk` time NOT NULL,
  `selisih_jam_masuk` time DEFAULT NULL,
  `telat` time DEFAULT NULL,
  `keterangan_masuk` text COLLATE utf8mb4_unicode_ci,
  `keterangan_keluar` text COLLATE utf8mb4_unicode_ci,
  `rekap_absen_id` bigint unsigned DEFAULT NULL,
  `lat_masuk` double DEFAULT NULL,
  `long_masuk` double DEFAULT NULL,
  `lat_pulang` double DEFAULT NULL,
  `long_pulang` double DEFAULT NULL,
  `foto_masuk` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jam_keluar` time DEFAULT NULL,
  `pulang_cepat` time DEFAULT NULL,
  `durasi_kerja` time DEFAULT NULL,
  `foto_keluar` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `presensi_karyawan_id_foreign` (`karyawan_id`),
  KEY `presensi_rekap_absen_id_foreign` (`rekap_absen_id`),
  CONSTRAINT `presensi_karyawan_id_foreign` FOREIGN KEY (`karyawan_id`) REFERENCES `karyawan` (`id`) ON DELETE CASCADE,
  CONSTRAINT `presensi_rekap_absen_id_foreign` FOREIGN KEY (`rekap_absen_id`) REFERENCES `rekap_absen` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.presensi: ~0 rows (approximately)

-- Dumping structure for table primadb.rekap_absen
CREATE TABLE IF NOT EXISTS `rekap_absen` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `karyawan_id` bigint unsigned NOT NULL,
  `tanggal` date NOT NULL,
  `kategori_absensi_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `rekap_absen_karyawan_id_foreign` (`karyawan_id`),
  KEY `rekap_absen_kategori_absensi_id_foreign` (`kategori_absensi_id`),
  CONSTRAINT `rekap_absen_karyawan_id_foreign` FOREIGN KEY (`karyawan_id`) REFERENCES `karyawan` (`id`) ON DELETE CASCADE,
  CONSTRAINT `rekap_absen_kategori_absensi_id_foreign` FOREIGN KEY (`kategori_absensi_id`) REFERENCES `kategori_absensi` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.rekap_absen: ~0 rows (approximately)

-- Dumping structure for table primadb.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.sessions: ~1 rows (approximately)
REPLACE INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('RUR4kHbmB9Dk4TXesGkewTPIXHxbcR2V61qZwIC5', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiQnVlN2R3ejZSa0h0aERkWFNTNVJhbXFXdFdUYzBTRldHZFJIMTJoaiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjt9czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hbGwtZW1wbG95ZWUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6NToiYWxlcnQiO2E6MDp7fX0=', 1767169956);

-- Dumping structure for table primadb.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table primadb.users: ~4 rows (approximately)
REPLACE INTO `users` (`id`, `name`, `username`, `password`, `created_at`, `updated_at`) VALUES
	(17, 'Suroso', '20251201', '$2y$12$tiyfGsS77.j5v8n0yvQ9R.Pchdhd9ozvY5RlKYg8HPN7PXr7knw0m', '2025-12-26 19:42:27', '2025-12-26 19:42:27'),
	(18, 'Razfan Satriani', '20251202', '$2y$12$ZZWFJZR3hc//qgYH6sbi/uOU8C9s7.QRyxwtYOQ5W7FI4Q6FH.Up2', '2025-12-31 00:10:09', '2025-12-31 00:10:09'),
	(25, 'amboy', '36058795', '$2y$12$e3AAOpdXeVU3QGX7AwpBl.QAANtnA5eVEtlkAxC4w3fk4AoeWrpha', '2025-12-31 01:30:57', '2025-12-31 01:30:57'),
	(27, 'amboy', '13917099', '$2y$12$h1OtsfOiwLGEZVH9gFSaruDbFFPY5okGv7/GtHzgFN1mtmfSXE4gS', '2025-12-31 01:32:34', '2025-12-31 01:32:34');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
