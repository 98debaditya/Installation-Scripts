#! usr/bin/bash
sudo apt update
sudo apt install wmctrl
sudo apt install xdotool
sudo apt install git
sudo apt install libinput-tools
cd ~/
git clone https://github.com/bulletmark/libinput-gestures.git ~/Documents/libinput-gestures
cd ~/Documents/libinput-gestures
sudo ./libinput-gestures-setup install
cd ~/
sudo apt install meson
libinput-gestures-setup autostart
libinput-gestures-setup start
git clone https://gitlab.com/cunidev/gestures ~/Documents/gestures
cd ~/Documents/gestures
meson build --prefix=/usr
ninja -C build
sudo ninja -C build install
cd ~/
