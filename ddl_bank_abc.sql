CREATE TABLE Pengguna (
    NIK CHAR(16) PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    alamat TEXT,
    no_hp VARCHAR(15),
    tanggal_lahir DATE,
    jenis_kelamin ENUM('L', 'P') NOT NULL
);

CREATE TABLE Rekening (
    no_rekening CHAR(10) PRIMARY KEY,
    NIK CHAR(16) NOT NULL,
    jenis_rekening ENUM('tabungan', 'giro', 'deposito') NOT NULL,
    saldo DECIMAL(15, 2) NOT NULL DEFAULT 0.00 CHECK (saldo >= 0),
    status_rekening ENUM('aktif', 'nonaktif', 'blokir') NOT NULL DEFAULT 'aktif',
    FOREIGN KEY (NIK) REFERENCES Pengguna(NIK) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Akun (
    NIK CHAR(16) PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    status_akun ENUM('aktif', 'nonaktif', 'suspend') NOT NULL DEFAULT 'aktif',
    tanggal_buat DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    terakhir_login DATETIME,
    FOREIGN KEY (NIK) REFERENCES Pengguna(NIK) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE History_rekening (
    id_history INT AUTO_INCREMENT PRIMARY KEY,
    no_rekening CHAR(10) NOT NULL,
    NIK CHAR(16) NOT NULL,
    tanggal_pembuatan DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    jenis_rekening VARCHAR(50),
    saldo_awal DECIMAL(15, 2),
    status_pembuatan VARCHAR(50),
    FOREIGN KEY (no_rekening) REFERENCES Rekening(no_rekening) ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (NIK) REFERENCES Pengguna(NIK) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Transaksi (
    id_transaksi CHAR(15) PRIMARY KEY,
    no_rekening CHAR(10) NOT NULL,
    tanggal_transaksi DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    jumlah_transaksi DECIMAL(15, 2) NOT NULL CHECK (jumlah_transaksi > 0),
    total_debit DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    total_kredit DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    status_transaksi ENUM('berhasil', 'gagal', 'pending') NOT NULL DEFAULT 'pending',
    FOREIGN KEY (no_rekening) REFERENCES Rekening(no_rekening) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Pembayaran (
    id_transaksi CHAR(15) PRIMARY KEY,
    jenis_pembayaran VARCHAR(50) NOT NULL,
    pajak DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    total_bayar DECIMAL(15, 2) NOT NULL CHECK (total_bayar > 0),
    waktu_bayar TIME NOT NULL,
    status ENUM('lunas', 'belum_lunas', 'gagal') NOT NULL DEFAULT 'belum_lunas',
    FOREIGN KEY (id_transaksi) REFERENCES Transaksi(id_transaksi) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Transfer (
    id_transaksi CHAR(15) PRIMARY KEY,
    rekening_penerima CHAR(10) NOT NULL,
    biaya_kirim DECIMAL(10, 2) NOT NULL DEFAULT 0.00 CHECK (biaya_kirim >= 0),
    catatan VARCHAR(255),
    FOREIGN KEY (id_transaksi) REFERENCES Transaksi(id_transaksi) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Investasi (
    id_transaksi CHAR(15) PRIMARY KEY,
    jenis_investasi VARCHAR(50) NOT NULL,
    jumlah_investasi DECIMAL(15, 2) NOT NULL CHECK (jumlah_investasi > 0),
    tanggal_mulai DATE NOT NULL,
    status_beli ENUM('aktif', 'terjual', 'expired') NOT NULL DEFAULT 'aktif',
    FOREIGN KEY (id_transaksi) REFERENCES Transaksi(id_transaksi) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Penjualan_investasi (
    id_penjualan INT AUTO_INCREMENT PRIMARY KEY,
    id_transaksi CHAR(15) NOT NULL,
    harga_jual DECIMAL(15, 2) NOT NULL CHECK (harga_jual > 0),
    tanggal_jual DATE NOT NULL,
    total_jual DECIMAL(15, 2) NOT NULL CHECK (total_jual > 0),
    status_jual ENUM('berhasil', 'gagal', 'pending') NOT NULL DEFAULT 'pending',
    FOREIGN KEY (id_transaksi) REFERENCES Investasi(id_transaksi) ON UPDATE CASCADE ON DELETE RESTRICT
);