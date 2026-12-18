-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 12 Des 2026 pada 07.48
-- Versi server: 10.11.19-MariaDB
-- Versi PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `db_nuvia`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `krs`
--

CREATE TABLE `krs` (
  `Id_KRS` int(11) NOT NULL,
  `NIM` varchar(15) NOT NULL,
  `Id_Mata_Kuliah` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `krs`
--

INSERT INTO `krs` (`Id_KRS`, `NIM`, `Id_Mata_Kuliah`) VALUES
(1, '25081494045', 1),
(2, '25081494045', 2),
(3, '25081494045', 3),
(9, '25081494057', 5),
(8, '25081494067', 4),
(4, '25081494088', 1),
(5, '25081494088', 2),
(6, '25081494088', 4),
(7, '25081494136', 2),
(10, '25081494136', 5);

-- --------------------------------------------------------

--
-- Struktur dari tabel `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `NIM` varchar(15) NOT NULL,
  `Nama_Mahasiswa` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mahasiswa`
--

INSERT INTO `mahasiswa` (`NIM`, `Nama_Mahasiswa`, `Email`, `Password`) VALUES
('25081494045', 'DIENA AQILAH IMTIYAZ', '25081494045@mhs.unesa.ac.id', 'hash_password_1'),
('25081494057', 'AHMAD IQBAL MUJAHIDINAL ADHA', '25081494057@mhs.unesa.ac.id', 'hash_password_5'),
('25081494067', 'NADIA NURIN NASUKHAH', '25081494067@mhs.unesa.ac.id', 'hash_password_4'),
('25081494088', 'ACHMAD RAYHAN', '25081494088@mhs.unesa.ac.id', 'hash_password_2'),
('25081494136', 'ANNISA RAHMANIA PUTRI ADISTI', '25081494136@mhs.unesa.ac.id', 'hash_password_3');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `Id_Mata_Kuliah` int(11) NOT NULL,
  `Nama_Mata_Kuliah` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mata_kuliah`
--

INSERT INTO `mata_kuliah` (`Id_Mata_Kuliah`, `Nama_Mata_Kuliah`) VALUES
(4, 'Analisis Bisnis'),
(5, 'Kewirausahaan Digital'),
(3, 'Manajemen Bisnis Digital'),
(2, 'Pemasaran Digital'),
(1, 'Perancangan Basis Data');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengingat`
--

CREATE TABLE `pengingat` (
  `Id_Pengingat` int(11) NOT NULL,
  `Id_Tugas` int(11) NOT NULL,
  `Waktu_Pengingat` datetime NOT NULL,
  `Status_Pengingat` varchar(20) NOT NULL DEFAULT 'Aktif'
) ;

--
-- Dumping data untuk tabel `pengingat`
--

INSERT INTO `pengingat` (`Id_Pengingat`, `Id_Tugas`, `Waktu_Pengingat`, `Status_Pengingat`) VALUES
(19, 28, '2026-11-04 08:00:00', 'Aktif'),
(20, 28, '2026-11-05 08:00:00', 'Aktif'),
(21, 29, '2026-11-11 08:00:00', 'Aktif'),
(22, 29, '2026-11-12 08:00:00', 'Aktif'),
(23, 30, '2026-11-07 08:00:00', 'Aktif'),
(24, 30, '2026-11-08 08:00:00', 'Aktif'),
(25, 31, '2026-11-17 08:00:00', 'Aktif'),
(26, 31, '2026-11-18 08:00:00', 'Aktif'),
(27, 32, '2026-11-19 08:00:00', 'Aktif'),
(28, 32, '2026-11-20 08:00:00', 'Aktif'),
(29, 33, '2026-11-09 08:00:00', 'Aktif'),
(30, 33, '2026-11-10 08:00:00', 'Aktif'),
(31, 34, '2026-11-14 08:00:00', 'Aktif'),
(32, 34, '2026-11-15 08:00:00', 'Aktif'),
(33, 35, '2026-11-21 08:00:00', 'Aktif'),
(34, 35, '2026-11-22 08:00:00', 'Aktif'),
(35, 36, '2026-11-13 08:00:00', 'Aktif'),
(36, 36, '2026-11-14 08:00:00', 'Aktif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tugas`
--

CREATE TABLE `tugas` (
  `Id_Tugas` int(11) NOT NULL,
  `Id_KRS` int(11) NOT NULL,
  `Judul_Tugas` varchar(150) NOT NULL,
  `Instruksi` text DEFAULT NULL,
  `Deadline` datetime NOT NULL,
  `Prioritas` varchar(20) NOT NULL,
  `Status_Tugas` varchar(20) NOT NULL DEFAULT 'Belum Selesai'
) ;

--
-- Dumping data untuk tabel `tugas`
--

INSERT INTO `tugas` (`Id_Tugas`, `Id_KRS`, `Judul_Tugas`, `Instruksi`, `Deadline`, `Prioritas`, `Status_Tugas`) VALUES
(28, 1, 'Membuat ERD NUVIA', 'Membuat ERD menggunakan studi kasus NUVIA', '2026-11-05 23:59:00', 'Tinggi', 'Selesai'),
(29, 1, 'Normalisasi Database', 'Melakukan normalisasi data sampai 3NF', '2026-11-12 23:59:00', 'Sedang', 'Selesai'),
(30, 2, 'Strategi Digital Marketing', 'Membuat strategi pemasaran digital', '2026-11-08 23:59:00', 'Tinggi', 'Selesai'),
(31, 2, 'Analisis SEO', 'Menganalisis strategi SEO website', '2026-11-18 23:59:00', 'Sedang', 'Selesai'),
(32, 3, 'Membuat Business Model Canvas', 'Menyusun BMC bisnis digital', '2026-11-20 23:59:00', 'Tinggi', 'Dalam Proses'),
(33, 4, 'Membuat Query SQL', 'Membuat query SELECT dan JOIN', '2026-11-10 23:59:00', 'Tinggi', 'Selesai'),
(34, 5, 'Membuat Konten Promosi', 'Membuat konten promosi media sosial', '2026-11-15 23:59:00', 'Sedang', 'Selesai'),
(35, 6, 'Analisis SWOT', 'Membuat analisis SWOT bisnis', '2026-11-22 23:59:00', 'Rendah', 'Belum Dikerjakan'),
(36, 7, 'Riset Pasar', 'Melakukan riset kebutuhan konsumen', '2026-11-14 23:59:00', 'Tinggi', 'Selesai'),
(37, 8, 'Analisis Kompetitor', 'Menganalisis kompetitor bisnis digital', '2026-11-25 23:59:00', 'Sedang', 'Dalam Proses'),
(38, 9, 'Proposal Ide Bisnis', 'Membuat proposal ide bisnis digital', '2026-11-27 23:59:00', 'Tinggi', 'Belum Dikerjakan'),
(39, 9, 'Presentasi Bisnis', 'Membuat presentasi ide bisnis', '2026-11-30 23:59:00', 'Sedang', 'Belum Dikerjakan'),
(45, 1, 'Membuat Makalah Digital Marketing', 'Menyusun makalah strategi pemasaran digital', '2026-12-14 23:59:00', 'Tinggi', 'Belum Dikerjakan'),
(46, 2, 'Analisis Business Model Canvas', 'Menganalisis model bisnis suatu perusahaan', '2026-12-15 23:59:00', 'Sedang', 'Dalam Proses'),
(47, 3, 'Praktik Query Database', 'Membuat dan menjalankan query SQL', '2026-12-16 23:59:00', 'Tinggi', 'Belum Dikerjakan'),
(48, 4, 'Presentasi Design Thinking', 'Mempresentasikan hasil pengembangan prototype', '2026-12-18 23:59:00', 'Sedang', 'Belum Dikerjakan'),
(49, 5, 'Laporan Analisis Bisnis', 'Menyelesaikan laporan analisis bisnis', '2026-12-20 23:59:00', 'Rendah', 'Dalam Proses');

-- --------------------------------------------------------

--
-- Stand-in struktur untuk tampilan `v_deadline_terdekat`
-- (Lihat di bawah untuk tampilan aktual)
--
CREATE TABLE `v_deadline_terdekat` (
`Id_Tugas` int(11)
,`Judul_Tugas` varchar(150)
,`Nama_Mata_Kuliah` varchar(100)
,`Deadline` datetime
,`Prioritas` varchar(20)
,`Status_Tugas` varchar(20)
);

-- --------------------------------------------------------

--
-- Stand-in struktur untuk tampilan `v_mahasiswa_belum_selesai`
-- (Lihat di bawah untuk tampilan aktual)
--
CREATE TABLE `v_mahasiswa_belum_selesai` (
`NIM` varchar(15)
,`Nama_Mahasiswa` varchar(100)
,`Judul_Tugas` varchar(150)
,`Nama_Mata_Kuliah` varchar(100)
,`Deadline` datetime
,`Status_Tugas` varchar(20)
);

-- --------------------------------------------------------

--
-- Stand-in struktur untuk tampilan `v_rekap_status_tugas`
-- (Lihat di bawah untuk tampilan aktual)
--
CREATE TABLE `v_rekap_status_tugas` (
`Status_Tugas` varchar(20)
,`Jumlah_Tugas` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in struktur untuk tampilan `v_tugas_terbanyak`
-- (Lihat di bawah untuk tampilan aktual)
--
CREATE TABLE `v_tugas_terbanyak` (
`Id_Mata_Kuliah` int(11)
,`Nama_Mata_Kuliah` varchar(100)
,`Jumlah_Tugas` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in struktur untuk tampilan `v_tugas_terlambat`
-- (Lihat di bawah untuk tampilan aktual)
--
CREATE TABLE `v_tugas_terlambat` (
`Id_Tugas` int(11)
,`Judul_Tugas` varchar(150)
,`Nama_Mata_Kuliah` varchar(100)
,`Deadline` datetime
,`Status_Tugas` varchar(20)
);

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `krs`
--
ALTER TABLE `krs`
  ADD PRIMARY KEY (`Id_KRS`),
  ADD UNIQUE KEY `uq_krs_mahasiswa_matkul` (`NIM`,`Id_Mata_Kuliah`),
  ADD KEY `fk_krs_matkul` (`Id_Mata_Kuliah`);

--
-- Indeks untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`NIM`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indeks untuk tabel `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD PRIMARY KEY (`Id_Mata_Kuliah`),
  ADD UNIQUE KEY `Nama_Mata_Kuliah` (`Nama_Mata_Kuliah`);

--
-- Indeks untuk tabel `pengingat`
--
ALTER TABLE `pengingat`
  ADD PRIMARY KEY (`Id_Pengingat`),
  ADD KEY `fk_pengingat_tugas` (`Id_Tugas`);

--
-- Indeks untuk tabel `tugas`
--
ALTER TABLE `tugas`
  ADD PRIMARY KEY (`Id_Tugas`),
  ADD KEY `fk_tugas_krs` (`Id_KRS`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `krs`
--
ALTER TABLE `krs`
  MODIFY `Id_KRS` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  MODIFY `Id_Mata_Kuliah` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `pengingat`
--
ALTER TABLE `pengingat`
  MODIFY `Id_Pengingat` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tugas`
--
ALTER TABLE `tugas`
  MODIFY `Id_Tugas` int(11) NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------

--
-- Struktur untuk view `v_deadline_terdekat`
--
DROP TABLE IF EXISTS `v_deadline_terdekat`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_deadline_terdekat`  AS SELECT `t`.`Id_Tugas` AS `Id_Tugas`, `t`.`Judul_Tugas` AS `Judul_Tugas`, `mk`.`Nama_Mata_Kuliah` AS `Nama_Mata_Kuliah`, `t`.`Deadline` AS `Deadline`, `t`.`Prioritas` AS `Prioritas`, `t`.`Status_Tugas` AS `Status_Tugas` FROM ((`tugas` `t` join `krs` `k` on(`t`.`Id_KRS` = `k`.`Id_KRS`)) join `mata_kuliah` `mk` on(`k`.`Id_Mata_Kuliah` = `mk`.`Id_Mata_Kuliah`)) WHERE `t`.`Deadline` >= current_timestamp() AND `t`.`Status_Tugas` <> 'Selesai' ORDER BY `t`.`Deadline` ASC ;

-- --------------------------------------------------------

--
-- Struktur untuk view `v_mahasiswa_belum_selesai`
--
DROP TABLE IF EXISTS `v_mahasiswa_belum_selesai`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_mahasiswa_belum_selesai`  AS SELECT `m`.`NIM` AS `NIM`, `m`.`Nama_Mahasiswa` AS `Nama_Mahasiswa`, `t`.`Judul_Tugas` AS `Judul_Tugas`, `mk`.`Nama_Mata_Kuliah` AS `Nama_Mata_Kuliah`, `t`.`Deadline` AS `Deadline`, `t`.`Status_Tugas` AS `Status_Tugas` FROM (((`mahasiswa` `m` join `krs` `k` on(`m`.`NIM` = `k`.`NIM`)) join `tugas` `t` on(`k`.`Id_KRS` = `t`.`Id_KRS`)) join `mata_kuliah` `mk` on(`k`.`Id_Mata_Kuliah` = `mk`.`Id_Mata_Kuliah`)) WHERE `t`.`Status_Tugas` <> 'Selesai' ;

-- --------------------------------------------------------

--
-- Struktur untuk view `v_rekap_status_tugas`
--
DROP TABLE IF EXISTS `v_rekap_status_tugas`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_rekap_status_tugas`  AS SELECT `tugas`.`Status_Tugas` AS `Status_Tugas`, count(`tugas`.`Id_Tugas`) AS `Jumlah_Tugas` FROM `tugas` GROUP BY `tugas`.`Status_Tugas` ;

-- --------------------------------------------------------

--
-- Struktur untuk view `v_tugas_terbanyak`
--
DROP TABLE IF EXISTS `v_tugas_terbanyak`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_tugas_terbanyak`  AS SELECT `mk`.`Id_Mata_Kuliah` AS `Id_Mata_Kuliah`, `mk`.`Nama_Mata_Kuliah` AS `Nama_Mata_Kuliah`, count(`t`.`Id_Tugas`) AS `Jumlah_Tugas` FROM ((`mata_kuliah` `mk` join `krs` `k` on(`mk`.`Id_Mata_Kuliah` = `k`.`Id_Mata_Kuliah`)) join `tugas` `t` on(`k`.`Id_KRS` = `t`.`Id_KRS`)) GROUP BY `mk`.`Id_Mata_Kuliah`, `mk`.`Nama_Mata_Kuliah` ORDER BY count(`t`.`Id_Tugas`) DESC ;

-- --------------------------------------------------------

--
-- Struktur untuk view `v_tugas_terlambat`
--
DROP TABLE IF EXISTS `v_tugas_terlambat`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_tugas_terlambat`  AS SELECT `t`.`Id_Tugas` AS `Id_Tugas`, `t`.`Judul_Tugas` AS `Judul_Tugas`, `mk`.`Nama_Mata_Kuliah` AS `Nama_Mata_Kuliah`, `t`.`Deadline` AS `Deadline`, `t`.`Status_Tugas` AS `Status_Tugas` FROM ((`tugas` `t` join `krs` `k` on(`t`.`Id_KRS` = `k`.`Id_KRS`)) join `mata_kuliah` `mk` on(`k`.`Id_Mata_Kuliah` = `mk`.`Id_Mata_Kuliah`)) WHERE `t`.`Deadline` < current_timestamp() AND `t`.`Status_Tugas` <> 'Selesai' ;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `krs`
--
ALTER TABLE `krs`
  ADD CONSTRAINT `fk_krs_mahasiswa` FOREIGN KEY (`NIM`) REFERENCES `mahasiswa` (`NIM`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_krs_matkul` FOREIGN KEY (`Id_Mata_Kuliah`) REFERENCES `mata_kuliah` (`Id_Mata_Kuliah`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pengingat`
--
ALTER TABLE `pengingat`
  ADD CONSTRAINT `fk_pengingat_tugas` FOREIGN KEY (`Id_Tugas`) REFERENCES `tugas` (`Id_Tugas`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tugas`
--
ALTER TABLE `tugas`
  ADD CONSTRAINT `fk_tugas_krs` FOREIGN KEY (`Id_KRS`) REFERENCES `krs` (`Id_KRS`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
