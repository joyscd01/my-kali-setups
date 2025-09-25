#!/bin/bash

echo -e "\e[1m[📝] Updating System...\e[0m"
sudo apt update && sudo apt full-upgrade -y
 
echo -e "\e[1m[📝] Installing tools...\e[0m"
sudo apt install -y git curl wget thunar flameshot chromium chisel mingw-w64 feroxbuster obsidian snmp gobuster ffuf dirbuster burpsuite wpscan socat nishang hashcat sqlmap mariadb-client-core hydra smbmap smbclient netexec ldap-utils freerdp3-x11 proxychains golang-go fonts-ibm-plex
 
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

# Setting Desktop Wallpaper
echo -e "\e[1m[📝] Configuring...\e[0m"
mkdir -p ~/Pictures/
cp -f imgs/* ~/Pictures/
xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitor0/image-path -s ~/Pictures/kaligraph.png && xfdesktop --reload
 
# Setting custom color x Qt5/Qt6
sudo mkdir -p /usr/share/qt5ct/colors
sudo mkdir -p /usr/share/qt6ct/colors
sudo cp -f configs/Graphite.conf /usr/share/qt5ct/colors/Graphite.conf
sudo cp -f configs/Graphite.conf /usr/share/qt6ct/colors/Graphite.conf

# Setting GTK custom theme (Graphite-Light)
sudo cp -r configs/Graphite-Light /usr/share/themes/Graphite-Light
xfconf-query -c xsettings -p /Net/ThemeName -s "Graphite-Light"

# Setting Window Manager
xfconf-query -c xfwm4 -p /general/theme -s "Graphite-Light"

# Setting icons (oomox-Blackout)
sudo cp -r configs/BlackoutIcons /usr/share/icons/BlackoutIcons
xfconf-query -c xsettings -p /Net/IconThemeName -s "BlackoutIcons"
sudo chown -R root:root /usr/share/icons/BlackoutIcons
sudo find /usr/share/icons/BlackoutIcons -type d -exec chmod 755 {} \;
sudo find /usr/share/icons/BlackoutIcons -type f -exec chmod 644 {} \;
sudo gtk-update-icon-cache -f /usr/share/icons/BlackoutIcons
xfconf-query -c xfce4-desktop -p /desktop-icons/use-custom-background-color --create -t bool -s true
xfconf-query -c xfce4-desktop -p /desktop-icons/use-custom-label-background-color --create -t bool -s true

# .zshrc
cp -f configs/.zshrc "$HOME/.zshrc"
 
# Setting user img (.face)
cp -f imgs/.face "$HOME/.face"

# Configuring LightDM login wallpaper & style
sudo cp -f imgs/kaligraph.png /usr/share/backgrounds/kali-graphite-login.png
sudo chown root:root /usr/share/backgrounds/kali-graphite-login.png
sudo chmod 644 /usr/share/backgrounds/kali-graphite-login.png
sudo cp -f imgs/emblem-debian-symbolic.svg /usr/share/icons/emblem-debian-symbolic.svg
sudo cp /etc/lightdm/lightdm-gtk-greeter.conf /etc/lightdm/lightdm-gtk-greeter.conf.bak
sudo tee /etc/lightdm/lightdm-gtk-greeter.conf > /dev/null <<EOF
[greeter]
background=/usr/share/backgrounds/kali-graphite-login.png
theme-name = Graphite-Light
font-name = Cantarell 11
icon-theme-name = BlackoutIcons
xft-antialias = true
xft-dpi = 96
xft-hintstyle = slight
xft-rgba = rgb
indicators = ~host;~spacer;~session;~layout;~a11y;~clock;~power;
clock-format = %d %b, %H:%M
screensaver-timeout = 60
default-user-image = /usr/share/icons/emblem-debian-symbolic.svg
keyboard = onboard
EOF

# Setting qterminal preferences
mkdir -p ~/.config/qterminal.org
sudo tee ~/.config/qterminal.org/qterminal.ini > /dev/null <<EOF
[General]
colorScheme=BlackOnWhite
fontFamily=IBM Plex Mono
fontSize=12
EOF

# Setting custom icons
mkdir -p ~/.local/share/icons/hicolor/scalable/apps/
cp imgs/paper-plane-svgrepo-com.svg ~/.local/share/icons/hicolor/scalable/apps/
cp imgs/firefox-svgrepo-com.svg ~/.local/share/icons/hicolor/scalable/apps/
cp imgs/terminal-svgrepo-com.svg ~/.local/share/icons/hicolor/scalable/apps/
	
update-icon-caches ~/.local/share/icons/hicolor
	
xfconf-query -c xfce4-panel -p /plugins/plugin-1/button-icon -n -t string -s "paper-plane-svgrepo-com"
	
sed -i 's|^Icon=.*|Icon=firefox-svgrepo-com|' ~/.config/xfce4/panel/launcher-6/*.desktop
sed -i 's|^Icon=.*|Icon=terminal-svgrepo-com|' ~/.config/xfce4/panel/launcher-7/*.desktop


xfconf-query -c xfce4-panel -p /plugins/plugin-3 -r

xfconf-query -c xfce4-panel -p /plugins/plugin-3 -t string -s "launcher" --create
xfconf-query -c xfce4-panel -p /plugins/plugin-3/items -t string -s "desktop-launcher" --create

mkdir -p ~/.config/xfce4/panel/launcher-3/
cat > ~/.config/xfce4/panel/launcher-3/showdesktop.desktop << 'EOF'
[Desktop Entry]
Version=1.0
Type=Application
Name=Show Desktop
Comment=Minimize all windows and show the desktop
TryExec=xdotool
Exec=xdotool key super+d
Icon=desktop_mac
Terminal=false
StartupNotify=false
Categories=Utility;
OnlyShowIn=XFCE;
EOF

xfconf-query -c xfce4-panel -p /plugins/plugin-3/items -t string -s "showdesktop.desktop" --create
xfce4-panel -r

echo -e "\e[1m[DONE] Kali Graphite successfully configured! Please Reboot to apply all changes.\e[0m"
