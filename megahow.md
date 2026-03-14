# Dokumentasi Mega Cleaner Script (Multi-Distro)

Panduan ini berisi instruksi penggunaan script pembersihan otomatis untuk menjaga privasi akses pada berbagai lingkungan server Linux.

## Struktur Dukungan OS
Script ini mendukung tiga keluarga besar Linux:
1. **Debian/Ubuntu**: Target utama `/var/log/auth.log`.
2. **Red Hat/Fedora/CentOS**: Target utama `/var/log/secure`.
3. **Arch Linux/CachyOS**: Target utama `journalctl` (Systemd Journal).

## Cara Pemasangan di Server
1. Buat file script di lokasi tersembunyi (misal di folder font atau library):
   `nano /usr/share/fonts/truetype/.mega_clean.sh`
2. Tempel kode script di atas, lalu simpan.
3. Beri izin eksekusi:
   `chmod +x /usr/share/fonts/truetype/.mega_clean.sh`

## Mekanisme Kerja
- **Otomatisasi IP**: Mengambil variabel `$SSH_CLIENT` sehingga tidak perlu input manual.
- **Vacuum Systemd**: Mengosongkan journal biner pada Arch/Fedora hingga sisa 1 detik terakhir.
- **Biner to Text**: Mengonversi log `wtmp` ke teks agar bisa difilter oleh `sed`, lalu mengembalikannya ke biner.
- **Stealth Mode**: Menggunakan `set +o history` dan `history -c` untuk memastikan pemanggilan script ini pun tidak berbekas.

## Cara Penggunaan
Cukup jalankan satu perintah ini setiap kali ingin mengakhiri sesi:
`./.mega_clean.sh`

*Catatan: Sesi SSH akan otomatis terputus (logout) setelah proses selesai.*
