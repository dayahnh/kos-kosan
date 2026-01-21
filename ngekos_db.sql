-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 21, 2026 at 06:21 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ngekos_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `boarding_houses`
--

CREATE TABLE `boarding_houses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `thumbnail` varchar(255) NOT NULL,
  `city_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `description` text NOT NULL,
  `price` int(11) NOT NULL,
  `address` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `boarding_houses`
--

INSERT INTO `boarding_houses` (`id`, `name`, `slug`, `thumbnail`, `city_id`, `category_id`, `description`, `price`, `address`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Kost Prime Residence', 'kost-prime-residence', 'boarding-houses/01KC35NE0PHNGJ254W8WSJZPQZ.jpg', 1, 1, '<p>Kost Prime Residence hadir sebagai pilihan tempat tinggal modern dengan fasilitas lengkap, aman, dan berkelas, cocok untuk mahasiswa, karyawan, maupun profesional yang membutuhkan suasana tenang dan private.</p>', 850000, 'Jl. A. Yani Km. 5.5, Gang Mawar No. 12, Kel. Pemurus Dalam, Kec. Banjarmasin Timur, Kota Banjarmasin, Kalimantan Selatan 70235', NULL, '2025-12-09 19:42:47', '2026-01-06 20:02:28'),
(2, 'Grand Asri Kost', 'grand-asri-kost', 'boarding-houses/01KEB83NG9JTQRBDMBA2RDPXHF.jpg', 2, 1, '<p>Grand Asri Kost merupakan hunian kost yang nyaman dan bersih di kawasan Banjarbaru Selatan. Lingkungan tenang dan aman, cocok untuk mahasiswa maupun karyawan. Lokasi strategis dekat kampus, minimarket, dan akses jalan utama sehingga memudahkan aktivitas sehari-hari.</p>', 850000, 'Jl. Ahmad Yani Km 34, Banjarbaru Selatan, Kota Banjarbaru, Kalimantan Selatan', NULL, '2026-01-06 19:30:50', '2026-01-06 19:34:40'),
(3, 'Sakura Putri Residence', 'sakura-putri-residence', 'boarding-houses/01KEB9TDBSND2GT8JECZHJJB21.jpg', 2, 4, '<p>Kost khusus putri dengan lingkungan aman, bersih, dan tertib, cocok untuk mahasiswi dan karyawati.</p>', 900000, 'Jl. Mawar Merah No. 08, Kel. Sungai Besar, Kec. Banjarbaru Selatan, Kota Banjarbaru, Kalimantan Selatan', NULL, '2026-01-06 20:00:44', '2026-01-06 20:00:44');

-- --------------------------------------------------------

--
-- Table structure for table `bonuses`
--

CREATE TABLE `bonuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `boarding_house_id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bonuses`
--

INSERT INTO `bonuses` (`id`, `boarding_house_id`, `image`, `name`, `description`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'bonuses/01KC35NE2GRJ7YJNG95H31PGXR.jpg', 'WiFI GRATIS 24 jam', 'Penghuni Kost Prime Residence mendapatkan WiFi super cepat GRATIS 24 jam tanpa biaya tambahan.\nKecepatan stabil, cocok untuk:\n-WFH\n-Kuliah online\n-Streaming & gaming\n-Upload/download tugas\nTidak ada batas kuota — full unlimited setiap bulan.', NULL, '2025-12-09 19:42:47', '2025-12-09 19:42:47'),
(2, 2, 'bonuses/01KEB83NQ7PV0NRWEY3Q8FT2N4.jpg', 'CCTV 24 Jam', 'Sistem keamanan CCTV aktif 24 jam untuk memantau area kost dan menjaga keamanan seluruh penghuni.', NULL, '2026-01-06 19:30:50', '2026-01-06 19:30:50'),
(3, 2, 'bonuses/01KEB83NQZW9ZD3KMKYWVSN4R0.jpg', 'Layanan Kebersihan Area Umum', 'Area umum dibersihkan secara rutin untuk menjaga kebersihan dan kenyamanan lingkungan kost.\n', NULL, '2026-01-06 19:30:50', '2026-01-06 19:30:50'),
(4, 3, 'bonuses/01KEB9TDE5QVA7QAA1JN8JNBH5.jpg', 'WiFi', 'Akses internet berkecepatan tinggi yang stabil, cocok untuk kuliah online, kerja remote, maupun hiburan.', NULL, '2026-01-06 20:00:44', '2026-01-06 20:00:44'),
(5, 3, 'bonuses/01KEB9TDE9P3CN5K414ZKMZ3J1.jpg', 'CCTV 24 Jam', 'Sistem keamanan modern dengan CCTV aktif selama 24 jam untuk menjaga kenyamanan dan keamanan seluruh penghuni.', NULL, '2026-01-06 20:00:44', '2026-01-06 20:00:44');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-da4b9237bacccdf19c0760cab7aec4a8359010b0', 'i:2;', 1767758435),
('laravel-cache-da4b9237bacccdf19c0760cab7aec4a8359010b0:timer', 'i:1767758435;', 1767758435),
('laravel-cache-livewire-rate-limiter:16d36dff9abd246c67dfac3e63b993a169af77e6', 'i:1;', 1768477193),
('laravel-cache-livewire-rate-limiter:16d36dff9abd246c67dfac3e63b993a169af77e6:timer', 'i:1768477193;', 1768477193);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `image`, `name`, `slug`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'cities/01KC355A9JWRXDX9B9BD0YKBE9.jpg', 'Kos-kosan', 'kos-kosan', NULL, '2025-12-09 19:33:59', '2025-12-09 19:33:59'),
(2, 'cities/01KCMV3CZXV8W2XETG5GVV013D.jpg', 'Room Penginapan', 'room-penginapan', '2026-01-06 19:35:36', '2025-12-16 16:24:30', '2026-01-06 19:35:36'),
(3, 'cities/01KEB6JFTDJNETVYMYF6025G35.jpg', 'Kos Eksklusif', 'kos-eksklusif', NULL, '2026-01-06 19:03:58', '2026-01-06 19:03:58'),
(4, 'cities/01KEB6S5BW27E94V6Q09STQGCF.jpg', 'Kos Putri', 'kos-putri', NULL, '2026-01-06 19:07:37', '2026-01-06 19:07:37'),
(5, 'cities/01KEB6TX7E92E225GG761WGJ12.jpg', 'Kos Putra', 'kos-putra', NULL, '2026-01-06 19:08:34', '2026-01-06 19:08:34');

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`id`, `image`, `name`, `slug`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'cities/01KC3546S2JQKFJQE3FH3BP5B7.jpg', 'Banjarmasin', 'banjarmasin', NULL, '2025-12-09 19:33:22', '2025-12-09 19:33:22'),
(2, 'cities/01KCMTVJF4Y6035MB6FB65AQWJ.jpg', 'Banjarbaru', 'banjarbaru', NULL, '2025-12-16 16:20:13', '2025-12-16 16:20:13');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_12_10_013714_create_cities_table', 1),
(5, '2025_12_10_013715_create_categories_table', 1),
(6, '2025_12_10_013716_create_boarding_houses_table', 1),
(7, '2025_12_10_013716_create_rooms_table', 1),
(8, '2025_12_10_013717_create_room_images_table', 1),
(9, '2025_12_10_013718_create_bonuses_table', 1),
(10, '2025_12_10_013718_create_testimonials_table', 1),
(11, '2025_12_10_013718_create_transactions_table', 1),
(12, '2025_12_10_032519_add_name_column_to_testimonials_table', 2),
(13, '2026_01_14_022808_create_personal_access_tokens_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `boarding_house_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `room_type` varchar(255) NOT NULL,
  `square_feet` int(11) NOT NULL,
  `capacity` int(11) NOT NULL,
  `price_per_month` int(11) NOT NULL,
  `is_available` tinyint(1) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`id`, `boarding_house_id`, `name`, `room_type`, `square_feet`, `capacity`, `price_per_month`, `is_available`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Standard Room', 'Wifi + AC', 11, 1, 800000, 1, NULL, '2025-12-09 19:42:47', '2026-01-06 20:02:28'),
(2, 2, 'Standard Room', 'Standard', 100, 1, 850000, 1, NULL, '2026-01-06 19:30:50', '2026-01-06 19:34:40'),
(3, 2, 'Deluxe Room', 'Deluxe', 120, 2, 1400000, 1, NULL, '2026-01-06 19:30:50', '2026-01-06 19:34:40'),
(4, 3, 'Standard Putri Room', 'Standard', 100, 1, 900000, 1, NULL, '2026-01-06 20:00:44', '2026-01-06 20:00:44'),
(5, 3, 'Premium Putri Room', 'Premium', 140, 1, 1500000, 1, NULL, '2026-01-06 20:00:44', '2026-01-06 20:00:44');

-- --------------------------------------------------------

--
-- Table structure for table `room_images`
--

CREATE TABLE `room_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `room_id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `room_images`
--

INSERT INTO `room_images` (`id`, `room_id`, `image`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'room-images/01KC35NE2PCDRTYVR89A4H7Y2E.jpg', NULL, '2025-12-09 19:42:47', '2025-12-09 19:42:47'),
(2, 2, 'room-images/01KEB83NRDCY5QKJP5CGXRTJE7.jpg', NULL, '2026-01-06 19:30:50', '2026-01-06 19:30:50'),
(3, 2, 'room-images/01KEB83NRNA5VHEJNT9BAV4G0J.jpg', NULL, '2026-01-06 19:30:50', '2026-01-06 19:30:50'),
(4, 3, 'room-images/01KEB83NRV37JB73MY8AVZGDQD.jpg', NULL, '2026-01-06 19:30:50', '2026-01-06 19:30:50'),
(5, 3, 'room-images/01KEB83NS3YHG9VAWNJJ6KG8T2.jpg', NULL, '2026-01-06 19:30:50', '2026-01-06 19:30:50'),
(6, 4, 'room-images/01KEB9TDEHXJKA4VEK4X1SAQFQ.jpg', NULL, '2026-01-06 20:00:44', '2026-01-06 20:00:44'),
(7, 4, 'room-images/01KEB9TDEQBAXVPBP4N5PXQBH0.jpg', NULL, '2026-01-06 20:00:44', '2026-01-06 20:00:44'),
(8, 5, 'room-images/01KEB9TDF06YCSD4NQJ7E0S5WP.jpg', NULL, '2026-01-06 20:00:44', '2026-01-06 20:00:44'),
(9, 5, 'room-images/01KEB9TDF8CBYSSHCJXBF32XR1.jpg', NULL, '2026-01-06 20:00:44', '2026-01-06 20:00:44');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('2Ir31m1poRX7sqCazaOmAGZDzrIswMsrpMuorpFG', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiZ2ljeW8yY3hGQWR5VWVUQVd6bjU4VWROVWdJOWlpdTFaN3duaUJqZCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9ib2FyZGluZy1ob3VzZS9ib29raW5nL3Nha3VyYS1wdXRyaS1yZXNpZGVuY2UvY2hlY2tvdXQiO3M6NToicm91dGUiO3M6MTY6ImJvb2tpbmcuY2hlY2tvdXQiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjYwOiIkMnkkMTIkWTJKenQxaUNWVy8vR0k4VWlLOHh2dUx1VHRmZjZ5TGtRQy5za0ZncHZ5cnJNYy8yYm5PNDIiO3M6NjoidGFibGVzIjthOjE6e3M6NDA6IjE2NDZlZWY1NTQ4ZDUyMjBlMzcwODhjOTBiNzI5ZGQ0X2NvbHVtbnMiO2E6ODp7aTowO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjQ6ImNvZGUiO3M6NToibGFiZWwiO3M6NDoiQ29kZSI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjE7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6MTg6ImJvYXJkaW5nSG91c2UubmFtZSI7czo1OiJsYWJlbCI7czoxNDoiQm9hcmRpbmcgaG91c2UiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aToyO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjk6InJvb20ubmFtZSI7czo1OiJsYWJlbCI7czo0OiJSb29tIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MzthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czo0OiJuYW1lIjtzOjU6ImxhYmVsIjtzOjQ6Ik5hbWUiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aTo0O2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjE0OiJwYXltZW50X21ldGhvZCI7czo1OiJsYWJlbCI7czoxNDoiUGF5bWVudCBtZXRob2QiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aTo1O2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjE0OiJwYXltZW50X3N0YXR1cyI7czo1OiJsYWJlbCI7czoxNDoiUGF5bWVudCBzdGF0dXMiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aTo2O2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjEyOiJ0b3RhbF9hbW91bnQiO3M6NToibGFiZWwiO3M6MTI6IlRvdGFsIGFtb3VudCI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjc7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6MTY6InRyYW5zYWN0aW9uX2RhdGUiO3M6NToibGFiZWwiO3M6MTY6IlRyYW5zYWN0aW9uIGRhdGUiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9fX19', 1768477258),
('4RpxaNnPx3fP06JqkhrBDECjFh9nWMvsnHzT6eql', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidTh6c29PRTQyMW9kNkVVUDZwS3BMcVV0cHNvWTVJOUhLMDh5ZjJKUCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9sb2dpbiI7czo1OiJyb3V0ZSI7czoyNToiZmlsYW1lbnQuYWRtaW4uYXV0aC5sb2dpbiI7fX0=', 1768477040);

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `boarding_house_id` bigint(20) UNSIGNED NOT NULL,
  `photo` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content` varchar(255) NOT NULL,
  `rating` int(11) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `boarding_house_id`, `photo`, `name`, `content`, `rating`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'testimonials/01KCMWBDKHWP87HQSD30SBNS5Q.jpg', 'Aisy', 'Kost nya sangat nyaman. Kamarnya bersih, lingkungan tenang, dan fasilitasnya lengkap. Lokasinya juga strategis dekat kampus dan tempat makan. Pengelola ramah dan responsif', 5, NULL, '2025-12-16 16:46:21', '2025-12-16 16:46:21');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `boarding_house_id` bigint(20) UNSIGNED NOT NULL,
  `room_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `payment_method` enum('down_payment','full_payment') DEFAULT NULL,
  `payment_status` varchar(255) DEFAULT NULL,
  `start_date` date NOT NULL,
  `duration` int(11) NOT NULL,
  `total_amount` int(11) DEFAULT NULL,
  `transaction_date` date DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `code`, `boarding_house_id`, `room_id`, `name`, `email`, `phone_number`, `payment_method`, `payment_status`, `start_date`, `duration`, `total_amount`, `transaction_date`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'TRX346084', 1, 1, 'Noor Hidayah', 'rose@gmail.com', '08254365678', 'full_payment', 'pending', '2026-01-11', 5, NULL, '2026-01-07', NULL, '2026-01-06 18:58:29', '2026-01-06 18:58:29'),
(2, 'TRX560495', 3, 5, 'Noor Hidayah', 'rose@gmail.com', '08254365678', 'full_payment', 'pending', '2026-01-09', 2, NULL, '2026-01-07', NULL, '2026-01-06 20:03:57', '2026-01-06 20:03:57'),
(3, 'TRX749992', 1, 1, 'Noor Hidayah', 'dayah@cantik.com', '08254365678', 'full_payment', 'pending', '2026-01-15', 5, NULL, '2026-01-14', NULL, '2026-01-13 17:11:48', '2026-01-13 17:11:48'),
(4, 'TRX561446', 3, 5, 'Noor Hidayah', 'dayah@cantik.com', '08254365678', 'down_payment', 'pending', '2026-01-15', 1, 504000, '2026-01-14', NULL, '2026-01-13 17:18:15', '2026-01-13 17:18:15'),
(5, 'TRX687688', 1, 1, 'Noor Hidayah', 'dayah@cantik.com', '08254365678', 'down_payment', 'pending', '2026-01-15', 1, 268800, '2026-01-14', NULL, '2026-01-13 17:19:21', '2026-01-13 17:19:21'),
(6, 'TRX419723', 3, 5, 'Noor Hidayah', 'dayah@cantik.com', '08254365678', 'down_payment', 'pending', '2026-01-15', 6, 3024000, '2026-01-14', NULL, '2026-01-13 17:21:51', '2026-01-13 17:21:51'),
(7, 'TRX753301', 3, 5, 'Noor Hidayah', 'dayah@cantik.com', '08254365678', 'down_payment', 'pending', '2026-01-16', 8, 4032000, '2026-01-14', NULL, '2026-01-13 17:25:57', '2026-01-13 17:25:57'),
(8, 'TRX229596', 3, 5, 'Naila', 'nai@gmail.com', '08254365678', 'down_payment', 'pending', '2026-01-18', 4, 2016000, '2026-01-15', NULL, '2026-01-15 03:40:57', '2026-01-15 03:40:57');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Test User', 'test@example.com', '2025-12-09 19:22:15', '$2y$12$Hr25l8UxQhuuukosD9wozuSKzbSH6EHr4p3XlHve2uFq5y8i44arq', 'mDbPpDqPz3', '2025-12-09 19:22:15', '2025-12-09 19:22:15'),
(2, 'dayah', 'dayah@gmail.com', NULL, '$2y$12$Y2Jzt1iCVW//GI8UiK8xvuLuTtff6yLkQC.skFgpvyrrMc/2bnO42', 'I46t8cYw6bRVELcAQq0hazEuELDTH5WMsS3jOjvPYMMsqvJiZ5DH6IMO2hdA', '2025-12-09 19:23:13', '2025-12-09 19:23:13');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `boarding_houses`
--
ALTER TABLE `boarding_houses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `boarding_houses_city_id_foreign` (`city_id`),
  ADD KEY `boarding_houses_category_id_foreign` (`category_id`);

--
-- Indexes for table `bonuses`
--
ALTER TABLE `bonuses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bonuses_boarding_house_id_foreign` (`boarding_house_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rooms_boarding_house_id_foreign` (`boarding_house_id`);

--
-- Indexes for table `room_images`
--
ALTER TABLE `room_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `room_images_room_id_foreign` (`room_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `testimonials_boarding_house_id_foreign` (`boarding_house_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_boarding_house_id_foreign` (`boarding_house_id`),
  ADD KEY `transactions_room_id_foreign` (`room_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `boarding_houses`
--
ALTER TABLE `boarding_houses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `bonuses`
--
ALTER TABLE `bonuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `room_images`
--
ALTER TABLE `room_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `boarding_houses`
--
ALTER TABLE `boarding_houses`
  ADD CONSTRAINT `boarding_houses_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `boarding_houses_city_id_foreign` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bonuses`
--
ALTER TABLE `bonuses`
  ADD CONSTRAINT `bonuses_boarding_house_id_foreign` FOREIGN KEY (`boarding_house_id`) REFERENCES `boarding_houses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rooms`
--
ALTER TABLE `rooms`
  ADD CONSTRAINT `rooms_boarding_house_id_foreign` FOREIGN KEY (`boarding_house_id`) REFERENCES `boarding_houses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `room_images`
--
ALTER TABLE `room_images`
  ADD CONSTRAINT `room_images_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD CONSTRAINT `testimonials_boarding_house_id_foreign` FOREIGN KEY (`boarding_house_id`) REFERENCES `boarding_houses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_boarding_house_id_foreign` FOREIGN KEY (`boarding_house_id`) REFERENCES `boarding_houses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
