#!/data/data/com.termux/files/usr/bin/bash

clear

# Colors
G="\e[32m"
B="\e[34m"
R="\e[31m"
Y="\e[33m"
C="\e[36m"
N="\e[0m"

banner() {
echo -e "${C}"
echo "======================================"
echo "   🔥 Cywallearn Toolkit V1 🔥"
echo "   Beginner Termux Setup Tool"
echo "======================================"
echo -e "${N}"
}

update_system() {
echo -e "${G}[+] Updating Termux...${N}"
pkg update -y && pkg upgrade -y
echo -e "${G}[✓] System Updated${N}"
sleep 2
}

install_essentials() {
echo -e "${Y}[+] Installing Essential Tools...${N}"
pkg install -y git curl wget nano python python2 php openssh unzip zip
pkg install -y figlet toilet lolcat
echo -e "${G}[✓] Essentials Installed${N}"
sleep 2
}

install_hacking_tools() {
echo -e "${Y}[+] Installing Ethical Hacking Tools...${N}"

pkg install -y nmap
pkg install -y hydra
pkg install -y sqlmap
pkg install -y net-tools
pkg install -y dnsutils

echo -e "${G}[✓] Basic Hacking Tools Installed${N}"
sleep 2
}

system_info() {
echo -e "${B}[*] System Information:${N}"
uname -a
echo ""
echo "Device Info:"
termux-info
sleep 3
}

storage_setup() {
echo -e "${Y}[+] Setting up storage access...${N}"
termux-setup-storage
echo -e "${G}[✓] Storage Ready${N}"
sleep 2
}

menu() {
banner
echo -e "${C}Select Option:${N}"
echo "1) Update & Upgrade Termux"
echo "2) Install Essential Tools"
echo "3) Install Hacking Tools"
echo "4) System Info"
echo "5) Setup Storage"
echo "6) Install Everything (Full Setup)"
echo "0) Exit"
echo ""
read -p "Enter choice: " choice

case $choice in
1) update_system ;;
2) install_essentials ;;
3) install_hacking_tools ;;
4) system_info ;;
5) storage_setup ;;
6)
update_system
install_essentials
install_hacking_tools
storage_setup
;;
0) exit ;;
*) echo "Invalid Option" ;;
esac
}

while true
do
menu
echo ""
read -p "Press Enter to continue..." x
clear
done
