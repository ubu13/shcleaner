# Dokumentasi Auto-Cleaner Linux

## Cara Pemasangan
1. Simpan script di lokasi tersembunyi: `nano /usr/share/fonts/truetype/.clean.sh`
2. Beri izin eksekusi: `chmod +x /usr/share/fonts/truetype/.clean.sh`

## Logika Kerja Script
- **Deteksi Otomatis:** Mengambil IP dari variabel `$SSH_CLIENT`.
- **In-Place Edit:** Menggunakan `sed -i` untuk menghapus baris tanpa membuat file cadangan.
- **Biner Editing:** Menggunakan `utmpdump` untuk memanipulasi file riwayat login (`last`).
- **RAM Wipe:** Menggunakan `history -c` untuk memastikan perintah pemanggilan script tidak membekas.

## Cara Penggunaan Aman
Cukup jalankan script dengan perintah:
`./.clean.sh`

Script akan otomatis membersihkan log dan langsung melakukan **logout** (exit).
