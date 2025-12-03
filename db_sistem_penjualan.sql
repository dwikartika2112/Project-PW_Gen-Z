-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 02 Des 2025 pada 19.55
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_sistem_penjualan`
--
CREATE DATABASE IF NOT EXISTS `db_sistem_penjualan` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `db_sistem_penjualan`;

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_penjualan`
--

CREATE TABLE IF NOT EXISTS `detail_penjualan` (
  `id_detail` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_transaksi` bigint(20) UNSIGNED NOT NULL,
  `id_produk` int(10) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL,
  `harga_satuan` decimal(13,2) NOT NULL,
  `subtotal` decimal(13,2) NOT NULL,
  PRIMARY KEY (`id_detail`),
  KEY `idx_id_transaksi` (`id_transaksi`),
  KEY `idx_id_produk` (`id_produk`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `detail_penjualan`
--

INSERT INTO `detail_penjualan` (`id_detail`, `id_transaksi`, `id_produk`, `qty`, `harga_satuan`, `subtotal`) VALUES
(1, 1, 2, 1, 4500.00, 4500.00),
(2, 1, 3, 2, 6000.00, 12000.00);

--
-- Trigger `detail_penjualan`
--
DELIMITER $$
CREATE TRIGGER `trg_kurangi_stok_setelah_insert` AFTER INSERT ON `detail_penjualan` FOR EACH ROW BEGIN
    UPDATE produk
    SET stok = stok - NEW.qty
    WHERE id_produk = NEW.id_produk;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_tambah_stok_setelah_delete` AFTER DELETE ON `detail_penjualan` FOR EACH ROW BEGIN
    UPDATE produk
    SET stok = stok + OLD.qty
    WHERE id_produk = OLD.id_produk;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_pesanan`
--

CREATE TABLE IF NOT EXISTS `detail_pesanan` (
  `id_detail_pesanan` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_pesanan` bigint(20) UNSIGNED NOT NULL,
  `id_produk` int(10) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL,
  `harga_satuan` decimal(13,2) NOT NULL,
  `subtotal` decimal(13,2) NOT NULL,
  PRIMARY KEY (`id_detail_pesanan`),
  KEY `idx_id_pesanan` (`id_pesanan`),
  KEY `idx_id_produk_pesanan` (`id_produk`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `detail_pesanan`
--

INSERT INTO `detail_pesanan` (`id_detail_pesanan`, `id_pesanan`, `id_produk`, `qty`, `harga_satuan`, `subtotal`) VALUES
(1, 1, 1, 1, 3000.00, 3000.00),
(2, 1, 4, 1, 7500.00, 7500.00),
(3, 1, 5, 1, 11000.00, 11000.00);

--
-- Trigger `detail_pesanan`
--
DELIMITER $$
CREATE TRIGGER `trg_kurangi_stok_pesanan_setelah_insert` AFTER INSERT ON `detail_pesanan` FOR EACH ROW BEGIN
    UPDATE produk
    SET stok = stok - NEW.qty
    WHERE id_produk = NEW.id_produk;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_tambah_stok_pesanan_setelah_delete` AFTER DELETE ON `detail_pesanan` FOR EACH ROW BEGIN
    UPDATE produk
    SET stok = stok + OLD.qty
    WHERE id_produk = OLD.id_produk;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori_produk`
--

CREATE TABLE IF NOT EXISTS `kategori_produk` (
  `id_kategori` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama_kategori` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_kategori`),
  UNIQUE KEY `uq_nama_kategori` (`nama_kategori`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kategori_produk`
--

INSERT INTO `kategori_produk` (`id_kategori`, `nama_kategori`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, 'Minuman', 'Berbagai jenis minuman', '2025-12-02 23:31:33', '2025-12-02 23:31:33'),
(2, 'Makanan', 'Berbagai jenis makanan ringan', '2025-12-02 23:31:33', '2025-12-02 23:31:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `log_aktivitas`
--

CREATE TABLE IF NOT EXISTS `log_aktivitas` (
  `id_log` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_user` int(10) UNSIGNED DEFAULT NULL,
  `aksi` varchar(100) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_log`),
  KEY `idx_id_user` (`id_user`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `log_aktivitas`
--

INSERT INTO `log_aktivitas` (`id_log`, `id_user`, `aksi`, `keterangan`, `created_at`) VALUES
(1, 1, 'login_gagal', 'Login gagal', '2025-12-03 01:45:37'),
(2, NULL, 'login_gagal', 'Login gagal', '2025-12-03 01:45:40'),
(3, 1, 'login_gagal', 'Login gagal', '2025-12-03 01:45:49'),
(4, 1, 'login_gagal', 'Login gagal', '2025-12-03 01:46:17'),
(5, 1, 'login_sukses', 'Login berhasil', '2025-12-03 01:51:22');

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `id_token` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NOT NULL,
  `token` char(64) NOT NULL,
  `expired_at` datetime NOT NULL,
  `used` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_token`),
  UNIQUE KEY `uq_token` (`token`),
  KEY `idx_token_user` (`user_id`),
  KEY `idx_token_expired_at` (`expired_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pelanggan`
--

CREATE TABLE IF NOT EXISTS `pelanggan` (
  `id_pelanggan` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama_lengkap` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_pelanggan`),
  UNIQUE KEY `uq_pelanggan_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pelanggan`
--

INSERT INTO `pelanggan` (`id_pelanggan`, `nama_lengkap`, `email`, `no_hp`, `alamat`, `created_at`, `updated_at`) VALUES
(1, 'Pelanggan Online 1', 'pelanggan1@example.com', '089999999999', 'Alamat Pelanggan 1', '2025-12-02 23:31:33', '2025-12-02 23:31:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pesanan`
--

CREATE TABLE IF NOT EXISTS `pesanan` (
  `id_pesanan` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_pesanan` varchar(50) NOT NULL,
  `id_pelanggan` int(10) UNSIGNED NOT NULL,
  `tanggal_pesanan` datetime NOT NULL DEFAULT current_timestamp(),
  `subtotal` decimal(13,2) NOT NULL DEFAULT 0.00,
  `diskon` decimal(13,2) NOT NULL DEFAULT 0.00,
  `pajak` decimal(13,2) NOT NULL DEFAULT 0.00,
  `ongkir` decimal(13,2) NOT NULL DEFAULT 0.00,
  `total_bayar` decimal(13,2) NOT NULL DEFAULT 0.00,
  `metode_pembayaran` enum('cash','transfer') NOT NULL,
  `status_pesanan` enum('pending','paid','shipping','done','cancelled') NOT NULL DEFAULT 'pending',
  `alamat_pengiriman` text NOT NULL,
  `no_resi` varchar(100) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_pesanan`),
  UNIQUE KEY `uq_kode_pesanan` (`kode_pesanan`),
  KEY `fk_pesanan_pelanggan` (`id_pelanggan`),
  KEY `idx_tanggal_pesanan` (`tanggal_pesanan`),
  KEY `idx_status_pesanan` (`status_pesanan`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pesanan`
--

INSERT INTO `pesanan` (`id_pesanan`, `kode_pesanan`, `id_pelanggan`, `tanggal_pesanan`, `subtotal`, `diskon`, `pajak`, `ongkir`, `total_bayar`, `metode_pembayaran`, `status_pesanan`, `alamat_pengiriman`, `no_resi`, `created_at`, `updated_at`) VALUES
(1, 'ORD-20250101-001', 1, '2025-01-01 11:30:00', 21000.00, 1000.00, 0.00, 10000.00, 30000.00, 'transfer', 'paid', 'Alamat Pengiriman Pelanggan 1', NULL, '2025-12-02 23:31:33', '2025-12-02 23:31:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `produk`
--

CREATE TABLE IF NOT EXISTS `produk` (
  `id_produk` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_kategori` int(10) UNSIGNED NOT NULL,
  `nama_produk` varchar(150) NOT NULL,
  `sku` varchar(50) DEFAULT NULL,
  `kode_barcode` varchar(100) DEFAULT NULL,
  `harga_beli` decimal(13,2) NOT NULL DEFAULT 0.00,
  `harga` decimal(13,2) NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `deskripsi_singkat` varchar(255) DEFAULT NULL,
  `path_gambar` varchar(255) DEFAULT NULL,
  `stok_minimum` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_produk`),
  UNIQUE KEY `uq_sku` (`sku`),
  UNIQUE KEY `uq_kode_barcode` (`kode_barcode`),
  KEY `idx_id_kategori` (`id_kategori`),
  KEY `idx_nama_produk` (`nama_produk`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `produk`
--

INSERT INTO `produk` (`id_produk`, `id_kategori`, `nama_produk`, `sku`, `kode_barcode`, `harga_beli`, `harga`, `stok`, `deskripsi_singkat`, `path_gambar`, `stok_minimum`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Air Mineral 600ml', 'SKU-AM600', 'BAR-AM600', 2000.00, 3000.00, 99, 'Air mineral botol 600ml', 'images/air_mineral_600.jpg', 20, 1, '2025-12-02 23:31:33', '2025-12-02 23:31:33'),
(2, 1, 'Teh Botol 350ml', 'SKU-TB350', 'BAR-TB350', 3000.00, 4500.00, 79, 'Teh botol siap minum', 'images/teh_botol_350.jpg', 15, 1, '2025-12-02 23:31:33', '2025-12-02 23:31:33'),
(3, 2, 'Keripik Kentang 50g', 'SKU-KK50', 'BAR-KK50', 4000.00, 6000.00, 48, 'Keripik kentang asin', 'images/keripik_kentang_50.jpg', 10, 1, '2025-12-02 23:31:33', '2025-12-02 23:31:33'),
(4, 2, 'Biskuit Cokelat 100g', 'SKU-BC100', 'BAR-BC100', 5000.00, 7500.00, 39, 'Biskuit cokelat', 'images/biskuit_cokelat_100.jpg', 8, 1, '2025-12-02 23:31:33', '2025-12-02 23:31:33'),
(5, 2, 'Roti Tawar 400g', 'SKU-RT400', 'BAR-RT400', 8000.00, 11000.00, 29, 'Roti tawar', 'images/roti_tawar_400.jpg', 5, 1, '2025-12-02 23:31:33', '2025-12-02 23:31:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi_penjualan`
--

CREATE TABLE IF NOT EXISTS `transaksi_penjualan` (
  `id_transaksi` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode_transaksi` varchar(50) NOT NULL,
  `tanggal_transaksi` datetime NOT NULL DEFAULT current_timestamp(),
  `id_kasir` int(10) UNSIGNED NOT NULL,
  `subtotal` decimal(13,2) NOT NULL DEFAULT 0.00,
  `diskon` decimal(13,2) NOT NULL DEFAULT 0.00,
  `pajak` decimal(13,2) NOT NULL DEFAULT 0.00,
  `total_bayar` decimal(13,2) NOT NULL DEFAULT 0.00,
  `metode_pembayaran` enum('cash','transfer') NOT NULL,
  `jumlah_dibayar` decimal(13,2) NOT NULL DEFAULT 0.00,
  `kembalian` decimal(13,2) NOT NULL DEFAULT 0.00,
  `status` enum('lunas','void') NOT NULL DEFAULT 'lunas',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_transaksi`),
  UNIQUE KEY `uq_kode_transaksi` (`kode_transaksi`),
  KEY `idx_tanggal_transaksi` (`tanggal_transaksi`),
  KEY `idx_id_kasir` (`id_kasir`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `transaksi_penjualan`
--

INSERT INTO `transaksi_penjualan` (`id_transaksi`, `kode_transaksi`, `tanggal_transaksi`, `id_kasir`, `subtotal`, `diskon`, `pajak`, `total_bayar`, `metode_pembayaran`, `jumlah_dibayar`, `kembalian`, `status`, `created_at`, `updated_at`) VALUES
(1, 'TRX-20250101-001', '2025-01-01 10:15:00', 2, 16500.00, 0.00, 0.00, 16500.00, 'cash', 20000.00, 3500.00, 'lunas', '2025-12-02 23:31:33', '2025-12-02 23:31:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE IF NOT EXISTS `users` (
  `id_user` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama_lengkap` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `level_akses` enum('master_admin','karyawan','umum') NOT NULL DEFAULT 'umum',
  `status_akun` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `uq_username` (`username`),
  UNIQUE KEY `uq_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id_user`, `nama_lengkap`, `username`, `password_hash`, `email`, `no_hp`, `alamat`, `level_akses`, `status_akun`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'admin', '$2y$10$9xRZSsYyv5AGOhW8IxEDP.Wx111Hs6vv85baGDfUo67dJkDLOdMdm', 'admin@example.com', '081111111111', 'Alamat Admin', 'master_admin', 'aktif', '2025-12-02 23:31:32', '2025-12-03 01:51:08'),
(2, 'Kasir Toko', 'kasir1', '$2y$10$9xRZSsYyv5AGOhW8IxEDP.Wx111Hs6vv85baGDfUo67dJkDLOdMdm', 'kasir1@example.com', '082222222222', 'Alamat Kasir', 'karyawan', 'aktif', '2025-12-02 23:31:32', '2025-12-03 01:51:08'),
(3, 'User Umum', 'user1', '$2y$10$9xRZSsYyv5AGOhW8IxEDP.Wx111Hs6vv85baGDfUo67dJkDLOdMdm', 'user1@example.com', '083333333333', 'Alamat User Umum', 'umum', 'aktif', '2025-12-02 23:31:32', '2025-12-03 01:51:08');

-- --------------------------------------------------------

--
-- Stand-in struktur untuk tampilan `v_laporan_profit`
-- (Lihat di bawah untuk tampilan aktual)
--
CREATE TABLE IF NOT EXISTS `v_laporan_profit` (
`id_transaksi` bigint(20) unsigned
,`tanggal_transaksi` datetime
,`id_kasir` int(10) unsigned
,`nama_kasir` varchar(100)
,`total_harga_beli` decimal(45,2)
,`total_penjualan_kotor` decimal(35,2)
,`total_profit` decimal(46,2)
);

-- --------------------------------------------------------

--
-- Stand-in struktur untuk tampilan `v_produk_stok_rendah`
-- (Lihat di bawah untuk tampilan aktual)
--
CREATE TABLE IF NOT EXISTS `v_produk_stok_rendah` (
`id_produk` int(10) unsigned
,`nama_produk` varchar(150)
,`stok` int(11)
,`stok_minimum` int(11)
,`nama_kategori` varchar(100)
);

-- --------------------------------------------------------

--
-- Stand-in struktur untuk tampilan `v_ranking_kasir`
-- (Lihat di bawah untuk tampilan aktual)
--
CREATE TABLE IF NOT EXISTS `v_ranking_kasir` (
`id_user` int(10) unsigned
,`nama_lengkap` varchar(100)
,`total_transaksi` bigint(21)
,`total_penjualan` decimal(35,2)
);

-- --------------------------------------------------------

--
-- Stand-in struktur untuk tampilan `v_rekap_penjualan_harian`
-- (Lihat di bawah untuk tampilan aktual)
--
CREATE TABLE IF NOT EXISTS `v_rekap_penjualan_harian` (
`tanggal` date
,`jumlah_transaksi` bigint(21)
,`total_subtotal` decimal(35,2)
,`total_diskon` decimal(35,2)
,`total_pajak` decimal(35,2)
,`total_penjualan` decimal(35,2)
);

-- --------------------------------------------------------

--
-- Struktur untuk view `v_laporan_profit`
--
DROP TABLE IF EXISTS `v_laporan_profit`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_laporan_profit`  AS SELECT `t`.`id_transaksi` AS `id_transaksi`, `t`.`tanggal_transaksi` AS `tanggal_transaksi`, `t`.`id_kasir` AS `id_kasir`, `u`.`nama_lengkap` AS `nama_kasir`, sum(`d`.`qty` * `p`.`harga_beli`) AS `total_harga_beli`, sum(`d`.`subtotal`) AS `total_penjualan_kotor`, sum(`d`.`subtotal`) - sum(`d`.`qty` * `p`.`harga_beli`) AS `total_profit` FROM (((`transaksi_penjualan` `t` join `detail_penjualan` `d` on(`t`.`id_transaksi` = `d`.`id_transaksi`)) join `produk` `p` on(`d`.`id_produk` = `p`.`id_produk`)) join `users` `u` on(`t`.`id_kasir` = `u`.`id_user`)) WHERE `t`.`status` = 'lunas' GROUP BY `t`.`id_transaksi`, `t`.`tanggal_transaksi`, `t`.`id_kasir`, `u`.`nama_lengkap` ;

-- --------------------------------------------------------

--
-- Struktur untuk view `v_produk_stok_rendah`
--
DROP TABLE IF EXISTS `v_produk_stok_rendah`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_produk_stok_rendah`  AS SELECT `p`.`id_produk` AS `id_produk`, `p`.`nama_produk` AS `nama_produk`, `p`.`stok` AS `stok`, `p`.`stok_minimum` AS `stok_minimum`, `k`.`nama_kategori` AS `nama_kategori` FROM (`produk` `p` join `kategori_produk` `k` on(`p`.`id_kategori` = `k`.`id_kategori`)) WHERE `p`.`is_active` = 1 AND `p`.`stok` <= `p`.`stok_minimum` ;

-- --------------------------------------------------------

--
-- Struktur untuk view `v_ranking_kasir`
--
DROP TABLE IF EXISTS `v_ranking_kasir`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_ranking_kasir`  AS SELECT `u`.`id_user` AS `id_user`, `u`.`nama_lengkap` AS `nama_lengkap`, count(`t`.`id_transaksi`) AS `total_transaksi`, sum(`t`.`total_bayar`) AS `total_penjualan` FROM (`transaksi_penjualan` `t` join `users` `u` on(`t`.`id_kasir` = `u`.`id_user`)) WHERE `t`.`status` = 'lunas' GROUP BY `u`.`id_user`, `u`.`nama_lengkap` ORDER BY sum(`t`.`total_bayar`) DESC ;

-- --------------------------------------------------------

--
-- Struktur untuk view `v_rekap_penjualan_harian`
--
DROP TABLE IF EXISTS `v_rekap_penjualan_harian`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_rekap_penjualan_harian`  AS SELECT cast(`t`.`tanggal_transaksi` as date) AS `tanggal`, count(0) AS `jumlah_transaksi`, sum(`t`.`subtotal`) AS `total_subtotal`, sum(`t`.`diskon`) AS `total_diskon`, sum(`t`.`pajak`) AS `total_pajak`, sum(`t`.`total_bayar`) AS `total_penjualan` FROM `transaksi_penjualan` AS `t` WHERE `t`.`status` = 'lunas' GROUP BY cast(`t`.`tanggal_transaksi` as date) ;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  ADD CONSTRAINT `fk_detail_penjualan_produk` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_penjualan_transaksi` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi_penjualan` (`id_transaksi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD CONSTRAINT `fk_detail_pesanan_pesanan` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_pesanan_produk` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD CONSTRAINT `fk_log_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD CONSTRAINT `fk_token_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  ADD CONSTRAINT `fk_pesanan_pelanggan` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD CONSTRAINT `fk_produk_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_produk` (`id_kategori`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `transaksi_penjualan`
--
ALTER TABLE `transaksi_penjualan`
  ADD CONSTRAINT `fk_penjualan_kasir` FOREIGN KEY (`id_kasir`) REFERENCES `users` (`id_user`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
