#!/bin/bash

echo -e "\e[1;31m[💔] Updating System...\e[0m"
sudo apt update && sudo apt full-upgrade -y

echo -e "\e[1;31m[💔] Installing tools...\e[0m"
sudo apt install -y dirbuster mingw-w64 smbmap obsidian curl thunar mariadb-client-core sqlmap flameshot proxychains smbclient chromium netexec burpsuite ldap-utils git socat nishang wget wpscan golang-go snmp freerdp3-x11 feroxbuster ffuf gobuster hydra chisel hashcat 

go install github.com/ropnop/kerbrute@latest

# Docker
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

# Setting Desktop Wallpaper
echo -e "\e[1;31m[💔] Configuring...\e[0m"
mkdir -p ~/Pictures/
cp -f imgs/* ~/Pictures/
xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitor0/image-path -s ~/Pictures/redk.png && xfdesktop --reload

# Setting custom color scheme x Qt5/Qt6
sudo mkdir -p /usr/share/qt5ct/colors
sudo mkdir -p /usr/share/qt6ct/colors
sudo cp -f configs/Kali-Red-Dark.conf /usr/share/qt5ct/colors/Kali-Red-Dark.conf
sudo cp -f configs/Kali-Red-Dark.conf /usr/share/qt6ct/colors/Kali-Red-Dark.conf

# Setting GTK custom theme (Arc-Red-Dark)
sudo cp -r configs/Arc-Red-Dark /usr/share/themes/Arc-Red-Dark
xfconf-query -c xsettings -p /Net/ThemeName -s "Arc-Red-Dark"

# Setting Window Manager (Daloa)
xfconf-query -c xfwm4 -p /general/theme -s "Daloa"

# Setting icons (Flat-Remix-Red-Dark)
xfconf-query -c xsettings -p /Net/IconThemeName -s "Flat-Remix-Red-Dark"

xfconf-query -c xfce4-panel -p /plugins/plugin-22/items -n -t string -s "+lock-screen" \
 -t string -s "-switch-user" \
 -t string -s "-separator" \
 -t string -s "-suspend" \
 -t string -s "-hibernate" \
 -t string -s "-hybrid-sleep" \
 -t string -s "-separator" \
 -t string -s "+shutdown" \
 -t string -s "-restart" \
 -t string -s "-separator" \
 -t string -s "-logout" \
 -t string -s "-logout-dialog"

# Setting red mouse selection
xfconf-query -c xfce4-desktop -p /desktop-icons/selection-box-color --create -t string -s "#ff0000"

# .zshrc
cp -f configs/.zshrc "$HOME/.zshrc"

# Custom cursor
mkdir -p ~/.icons
cp -r configs/Oxygen-Red ~/.icons

xfconf-query -c xsettings -p /Gtk/CursorThemeName -s 'Oxygen-Red'
xfconf-query -c xsettings -p /Gtk/CursorThemeSize -s 24

mkdir -p ~/.icons/default
echo -e "[Icon Theme]\nInherits=Oxygen-Red" > ~/.icons/default/index.theme

sudo cp -r configs/Oxygen-Red /usr/share/icons/
echo -e "[Icon Theme]\nInherits=Oxygen-Red" | sudo tee /usr/share/icons/default/index.theme > /dev/null

# Setting user img (.face)
cp -f imgs/.face "$HOME/.face"

# Configuring LightDM login wallpaper & style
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

# Setting qterminal preferences
mkdir -p ~/.config/qterminal.org
sudo tee ~/.config/qterminal.org/qterminal.ini > /dev/null <<EOF
[General]
colorScheme=Kali-Dark
fontFamily=Fira Code
fontSize=12
EOF

echo -e "\e[1;31m[DONE] Kali Rossa successfully configured! Please reboot to apply all changes.\e[0m"
