#!/bin/bash

# Warna untuk tampilan yang lebih cantik
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}=========================================${NC}"
echo -e "${GREEN}     VPS Setup: Aktifkan SSH Password     ${NC}"
echo -e "${GREEN}=========================================${NC}"
echo ""

# 1. Matikan file pengaturan khusus dari UpCloud (jika ada)
echo -e "${GREEN}[1/4] Menghapus pengaturan Cloud-Init (jika ada)...${NC}"
sudo rm -f /etc/ssh/sshd_config.d/50-cloud-init.conf 2>/dev/null

# 2. Ubah konfigurasi utama menjadi PasswordAuthentication yes
echo -e "${GREEN}[2/4] Mengaktifkan PasswordAuthentication di SSH...${NC}"
sudo sed -i 's/^#*PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
sudo sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config

# 3. Minta user memasukkan password baru
echo -e "${GREEN}[3/4] Mengatur password untuk user root...${NC}"
echo -e "${RED}PERHATIAN: Masukkan password baru di bawah ini.${NC}"
echo "Ketik password Anda, lalu tekan Enter. Kemudian ketik ulang sekali lagi untuk konfirmasi."
echo ""
sudo passwd root

# 4. Restart SSH
echo -e "${GREEN}[4/4] Merestart layanan SSH agar perubahan berlaku...${NC}"
sudo systemctl restart sshd

echo ""
echo -e "${GREEN}=========================================${NC}"
echo -e "${GREEN}✅ SCRIPT SELESAI!${NC}"
echo -e "${GREEN}Anda sekarang bisa login dari laptop lain menggunakan:${NC}"
echo -e "ssh root@$(hostname -I | awk '{print $1}')"
echo -e "(Gunakan password yang baru saja Anda buat)."
echo -e "${GREEN}=========================================${NC}"
