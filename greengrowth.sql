-- [05/12/2026 12:57 WIB - Yusna AZ] Rekonstruksi ulang 7 tabel proyek yang presisi (menggantikan dump tabel sistem MySQL) dengan kolom tanggal_lahir NULL dan status_lamaran default 'menunggu'
CREATE DATABASE IF NOT EXISTS greengrowth CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE greengrowth;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS lamaran;
DROP TABLE IF EXISTS lowongan;
DROP TABLE IF EXISTS artikel;
DROP TABLE IF EXISTS laporan;
DROP TABLE IF EXISTS program;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS admin_pemerintah;

CREATE TABLE admin_pemerintah (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    nama_admin VARCHAR(150) NOT NULL,
    email_admin VARCHAR(150) NOT NULL UNIQUE,
    admin_role VARCHAR(50) DEFAULT 'admin',
    password_admin VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    nama_user VARCHAR(150) NOT NULL,
    email_user VARCHAR(150) NOT NULL UNIQUE,
    user_role VARCHAR(50) DEFAULT 'user',
    password_user VARCHAR(255) NOT NULL,
    foto_user VARCHAR(255) NULL,
    gender VARCHAR(50) NULL,
    tanggal_lahir DATE NULL,
    pendidikan_tertinggi VARCHAR(100) NULL,
    softskill TEXT NULL,
    hardskill TEXT NULL,
    pengalaman TEXT NULL,
    no_hp VARCHAR(30) NULL,
    alamat TEXT NULL
) ENGINE=InnoDB;

CREATE TABLE program (
    program_id INT AUTO_INCREMENT PRIMARY KEY,
    nama_program VARCHAR(200) NOT NULL,
    sektor_program VARCHAR(100) NULL,
    tujuan_program TEXT NULL,
    lokasi_program VARCHAR(150) NULL,
    status_program VARCHAR(50) DEFAULT 'perencanaan',
    deskripsi_program TEXT NULL,
    admin_id INT NOT NULL,
    FOREIGN KEY (admin_id) REFERENCES admin_pemerintah(admin_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE lowongan (
    lowongan_id INT AUTO_INCREMENT PRIMARY KEY,
    program_id INT NOT NULL,
    judul_lowongan VARCHAR(200) NOT NULL,
    status_lowongan VARCHAR(50) DEFAULT 'dibuka',
    lowongan_min_umur INT NULL,
    lowongan_max_umur INT NULL,
    lowongan_keahlian TEXT NULL,
    lowongan_pengalaman TEXT NULL,
    lowongan_min_pendidikan VARCHAR(100) NULL,
    kuota_pekerja INT NULL,
    FOREIGN KEY (program_id) REFERENCES program(program_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE lamaran (
    lamaran_id INT AUTO_INCREMENT PRIMARY KEY,
    lowongan_id INT NOT NULL,
    user_id INT NOT NULL,
    status_lamaran VARCHAR(50) DEFAULT 'menunggu',
    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (lowongan_id) REFERENCES lowongan(lowongan_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE artikel (
    artikel_id INT AUTO_INCREMENT PRIMARY KEY,
    judul_artikel VARCHAR(255) NOT NULL,
    deskripsi TEXT NOT NULL,
    foto_artikel VARCHAR(255) NULL,
    program_id INT NULL,
    admin_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (program_id) REFERENCES program(program_id) ON DELETE SET NULL,
    FOREIGN KEY (admin_id) REFERENCES admin_pemerintah(admin_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE laporan (
    laporan_id INT AUTO_INCREMENT PRIMARY KEY,
    program_id INT NOT NULL,
    foto_laporan VARCHAR(255) NULL,
    laporan_tanggal DATE NOT NULL,
    laporan_persentase_progres INT DEFAULT 0,
    laporan_output_ekonomi VARCHAR(255) NULL,
    FOREIGN KEY (program_id) REFERENCES program(program_id) ON DELETE CASCADE
) ENGINE=InnoDB;

SET FOREIGN_KEY_CHECKS = 1;
