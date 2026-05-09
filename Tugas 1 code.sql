CREATE TABLE `DOKTER` (
  `id_dokter` int,
  `nama` varchar(30),
  `sp` varchar(30),
  `no_tlp` int,
  `kode_poli` int
);

CREATE TABLE `POLIKLINIK` (
  `kode_poli` int PRIMARY KEY,
  `nama_poli` varchar(20)
);

CREATE TABLE `PASIEN` (
  `NIK` int PRIMARY KEY,
  `nama` varchar(30),
  `alamat` varchar(50),
  `DOD` datetime
);

CREATE TABLE `PENDAFTARAN` (
  `no_antrean` int PRIMARY KEY,
  `tgl_daftar` datetime,
  `kode_poli` int,
  `NIK` int
);

CREATE TABLE `REKAM_MEDIS` (
  `no_rekam_medis` int,
  `NIK` int,
  `kode_obat` int,
  `tgl_rm` timestamp
);

CREATE TABLE `OBAT` (
  `kode_obat` int,
  `nama_obat` varchar(255),
  `harga` int
);

ALTER TABLE `DOKTER` ADD FOREIGN KEY (`kode_poli`) REFERENCES `POLIKLINIK` (`kode_poli`);

ALTER TABLE `PENDAFTARAN` ADD FOREIGN KEY (`kode_poli`) REFERENCES `POLIKLINIK` (`kode_poli`);

ALTER TABLE `OBAT` ADD FOREIGN KEY (`kode_obat`) REFERENCES `REKAM_MEDIS` (`kode_obat`);

ALTER TABLE `REKAM_MEDIS` ADD FOREIGN KEY (`NIK`) REFERENCES `PASIEN` (`NIK`);

ALTER TABLE `PENDAFTARAN` ADD FOREIGN KEY (`NIK`) REFERENCES `PASIEN` (`NIK`);
