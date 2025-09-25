# 📝 My kali graphite setup

### Preview:

![kali-graphite.png](kali-graphite.png)

---

## Installation:

1. Make the script executable: `chmod +x install.sh`

2. Run the script as a non-root user: `./install.sh`

3. Reboot: `sudo reboot`

## Post-Installation:

- If the Desktop wallpaper doesn't change, set it manually

- Set "Floating Xfce" as the Xfce Screensaver

- Adjust CPU Graph colors manually via panel properties

- If the GenMon plugin show "(genmon)XXX" instead of the VPN, right-click it → Properties → Uncheck **Label**, enter `/usr/share/kali-themes/xfce4-panel-genmon-vpnip.sh` in the **Command** field and change font to **Fira Code 11**

- If some icons or panel items don’t appear correctly, just run the script again to fix them (`./install.sh`)

.

### Feel free to optimize 📝
