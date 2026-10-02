#!/bin/bash

echo -e "\e[1;31m[💔] Updating System...\e[0m"
sudo apt update && sudo apt full-upgrade -y

echo -e "\e[1;31m[💔] Installing tools...\e[0m"
sudo apt install -y kali-desktop-i3-gaps i3blocks dirbuster mingw-w64 smbmap obsidian curl thunar mariadb-client-core sqlmap flameshot proxychains smbclient chromium netexec burpsuite ldap-utils git socat nishang wget wpscan golang-go snmp freerdp3-x11 feroxbuster ffuf gobuster hydra chisel hashcat

go install github.com/ropnop/kerbrute@latest

#Docker
sudo apt update && sudo apt install -y ca-certificates curl gnupg lsb-release
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg
RELEASE=$(lsb_release -cs)
if [ "$RELEASE" = "kali-rolling" ]; then
    RELEASE="bookworm"
fi
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/debian $RELEASE stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl enable docker
sudo systemctl start docker
sudo usermod -aG docker $USER

echo -e "\e[1;31m[💔] Configuring...\e[0m"
mkdir -p ~/Pictures
cp -f imgs/* ~/Pictures/

mkdir -p ~/.themes
sudo cp -r configs/Arc-Red-Dark /usr/share/themes/Arc-Red-Dark
cp configs/settings.ini ~/.config/gtk-3.0/settings.ini
gsettings set org.gnome.desktop.interface gtk-theme 'Arc-Red-Dark'
gsettings set org.gnome.desktop.interface icon-theme 'Flat-Remix-Red-Dark'

cp configs/.zshrc "$HOME/.zshrc"

mkdir -p ~/.icons
cp -r configs/Oxygen-Red ~/.icons
mkdir -p ~/.icons/default
echo -e "[Icon Theme]\nInherits=Oxygen-Red" > ~/.icons/default/index.theme
sudo cp -r configs/Oxygen-Red /usr/share/icons/
echo -e "[Icon Theme]\nInherits=Oxygen-Red" | sudo tee /usr/share/icons/default/index.theme > /dev/null

cp -f imgs/.face "$HOME/.face"

sudo cp -f imgs/redk.png /usr/share/backgrounds/kali-red-login.png
sudo cp /etc/lightdm/lightdm-gtk-greeter.conf /etc/lightdm/lightdm-gtk-greeter.conf.bak
sudo tee /etc/lightdm/lightdm-gtk-greeter.conf > /dev/null <<EOF
[greeter]
background=/usr/share/backgrounds/kali-red-login.png
theme-name = Arc-Red-Dark
font-name = Cantarell 11
icon-theme-name = Flat-Remix-Red-Dark
xft-antialias = true
xft-dpi = 96
xft-hintstyle = slight
xft-rgba = rgb
indicators = ~host;~spacer;~session;~layout;~a11y;~clock;~power;
clock-format = %d %b, %H:%M
screensaver-timeout = 60
default-user-image = #emblem-debian
keyboard = onboard
EOF

mkdir -p ~/.config/qterminal.org
sudo tee ~/.config/qterminal.org/qterminal.ini > /dev/null <<EOF
[General]
colorScheme=Kali-Dark
fontFamily=Fira Code
fontSize=14
TerminalTransparency=85
MenuVisible=false
EOF

mkdir -p ~/.config/i3blocks
cp configs/i3blocks.conf ~/.config/i3blocks/i3blocks.conf

mkdir -p ~/.config/scripts
cp configs/batterybar ~/.config/scripts/batterybar
cp configs/disk ~/.config/scripts/disk
cp configs/kali-vpn ~/.config/scripts/kali-vpn
cp configs/volume ~/.config/scripts/volume
chmod +x ~/.config/scripts/*

mkdir -p ~/.config/i3
cp configs/config ~/.config/i3/config

echo -e "\e[1;31m[DONE] Kali Rossa i3 successfully configured! Please reboot to apply all changes.\e[0m"
