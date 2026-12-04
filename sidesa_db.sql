-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 04 Des 2026 pada 06.08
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
-- Database: `sidesa_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `penduduk`
--

CREATE TABLE `penduduk` (
  `id` int(11) NOT NULL,
  `nik` varchar(16) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') NOT NULL,
  `jaga_id` int(11) DEFAULT NULL,
  `tgl_input` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `penduduk`
--

INSERT INTO `penduduk` (`id`, `nik`, `nama`, `jenis_kelamin`, `jaga_id`, `tgl_input`) VALUES
(1, '7106091906100001', 'GRAZILIA SWEETLY ENOCH', 'Perempuan', 5, '2026-05-11 08:18:29'),
(2, '7171086104050001', 'sweet', 'Laki-laki', 5, '2026-05-11 08:30:37'),
(3, '7106095402100002', 'ALDO BABINGA', 'Laki-laki', 1, '2026-05-11 10:55:16'),
(4, '1234567899765432', 'udin', 'Laki-laki', 3, '2026-05-25 02:48:08'),
(5, '1231231231231231', 'lindahh', 'Perempuan', 3, '2026-05-25 02:49:37');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengumuman`
--

CREATE TABLE `pengumuman` (
  `id` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `isi` text DEFAULT NULL,
  `tgl_posting` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pengumuman`
--

INSERT INTO `pengumuman` (`id`, `judul`, `kategori`, `isi`, `tgl_posting`) VALUES
(1, 'BANTUAN BLT', 'Urgent', 'YANG NAMA2 DI BAWAH INI', '2026-05-11 08:18:58'),
(2, 'kerja bakti', 'Kegiatan', 'kerja bakti di depan rumah', '2026-05-11 08:23:11');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `jaga_id` int(11) DEFAULT NULL,
  `role` enum('admin','kepala_jaga') DEFAULT 'kepala_jaga'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`, `jaga_id`, `role`) VALUES
(1, 'linda123', '$2y$10$G0vdB9menoOKLSYLRgAp5uPZKMN4UngErhqEutukAV676Q79HomA2', 'linda', 5, 'kepala_jaga'),
(2, 'jess', '$2y$10$psSVPl.S/G.QegYpVBxQVO3thPOX5nVAH0JMxvn/sQ0nVh9sBkpBq', 'jessica', 1, 'kepala_jaga'),
(3, 'sweet', '$2y$10$ynw5tH3Cb.Si/bbMEeoGNe7DZ5FNy3/hRM2YIJAZT4yhzGbPvDGqW', 'sweetly', 3, 'kepala_jaga');

-- --------------------------------------------------------

--
-- Struktur dari tabel `wilayah_jaga`
--

CREATE TABLE `wilayah_jaga` (
  `id_jaga` int(11) NOT NULL,
  `nama_jaga` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `wilayah_jaga`
--

INSERT INTO `wilayah_jaga` (`id_jaga`, `nama_jaga`) VALUES
(1, 'Jaga 1'),
(2, 'Jaga 2'),
(3, 'Jaga 3'),
(4, 'Jaga 4'),
(5, 'Jaga 5'),
(6, 'Jaga 6');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `penduduk`
--
ALTER TABLE `penduduk`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nik` (`nik`),
  ADD KEY `jaga_id` (`jaga_id`);

--
-- Indeks untuk tabel `pengumuman`
--
ALTER TABLE `pengumuman`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `jaga_id` (`jaga_id`);

--
-- Indeks untuk tabel `wilayah_jaga`
--
ALTER TABLE `wilayah_jaga`
  ADD PRIMARY KEY (`id_jaga`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `penduduk`
--
ALTER TABLE `penduduk`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `pengumuman`
--
ALTER TABLE `pengumuman`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `penduduk`
--
ALTER TABLE `penduduk`
  ADD CONSTRAINT `penduduk_ibfk_1` FOREIGN KEY (`jaga_id`) REFERENCES `wilayah_jaga` (`id_jaga`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`jaga_id`) REFERENCES `wilayah_jaga` (`id_jaga`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
