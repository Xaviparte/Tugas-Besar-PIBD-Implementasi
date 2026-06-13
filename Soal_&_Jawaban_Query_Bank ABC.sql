USE bank_abc

/*1. Tampilkan nomor rekening dan saldo yang memiliki saldo lebih dari Rp10.000.000.*/
SELECT no_rekening, saldo
FROM rekening 
WHERE saldo > 10000000;

/*2. Tampilkan ID transaksi, jenis investasi, dan jumlah investasi dari seluruh investasi yang berjenis saham.*/
SELECT id_transaksi, jenis_investasi, jumlah_investasi
FROM investasi
WHERE jenis_investasi = 'Saham';

/*3. Tampilkan NIK, email, dan status akun yang aktif.*/
SELECT NIK, email, status_akun
FROM akun
WHERE status_akun = 'Aktif';

/*4. Tampilkan jumlah rekening yang dimiliki oleh setiap pengguna*/
SELECT NIK, COUNT(no_rekening) AS jumlah_rekening
FROM Rekening
GROUP BY NIK;

/*5. Tampilkan nomor rekening, saldo, jenis rekening, dan NIK pemilik rekening yang memiliki saldo terbesar.*/
SELECT no_rekening, saldo, jenis_rekening, NIK
FROM Rekening
WHERE saldo = (
    SELECT MAX(saldo)
    FROM Rekening
);

/*6. Tampilkan investasi yang memiliki jumlah investasi di atas rata-rata seluruh investasi.*/
SELECT id_transaksi, jenis_investasi, jumlah_investasi
FROM investasi
WHERE jumlah_investasi >
      (
          SELECT AVG(jumlah_investasi)
          FROM investasi
      );
      
/*7. Tampilkan nama pengguna beserta nomor rekening yang dimilikinya.*/
SELECT p.nama, r.no_rekening
FROM pengguna p
JOIN rekening r ON p.NIK = r.NIK;

/*8. Tampilkan nama pengguna, nomor rekening, dan id transaksi yang pernah dilakukan.*/
SELECT p.nama, r.no_rekening, t.id_transaksi
FROM pengguna p
JOIN rekening r ON p.NIK = r.NIK
JOIN transaksi t ON r.no_rekening = t.no_rekening;

/*9. Tampilkan nama pengguna, nomor rekening, id transaksi, jenis pembayaran, dan jumlah transaksi pembayaran.*/
SELECT p.nama, r.no_rekening, t.id_transaksi, pb.jenis_pembayaran, t.jumlah_transaksi
FROM pengguna p
JOIN rekening r ON p.NIK = r.NIK
JOIN transaksi t ON r.no_rekening = t.no_rekening
JOIN pembayaran pb ON t.id_transaksi = pb.id_transaksi;