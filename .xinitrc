
sleep 2
xinput set-prop "ATTACK SHARK R5 Ultra Mouse 2.4G" "libinput Accel Profile Enabled" 0 1
xinput set-prop "ATTACK SHARK R5 Ultra Mouse 2.4G" "libinput Accel Speed" -0.7
xinput set-prop "ATTACK SHARK R5 Ultra Mouse" "libinput Accel Speed" -0.7

xrandr   --output HDMI-0 --mode 1920x1080 --rate 143.94 --rotate left --pos 0x0   --output DP-0 --mode 1920x1080 --rate 280 --pos 1080x725

xinput set-prop "ATTACK SHARK R5 Ultra Mouse 2.4G" "libinput Accel Speed" -0.2

pipewire &
wireplumber &
pipewire-pulse &

xwallpaper --zoom /home/larpintosh/Downloads/wallhaven-vp2z25.jpg
xwallpaper --output DP-0 --zoom ~/Downloads/wallhaven-vp2z25.jpg --output HDMI-0 --zoom ~/Downloads/wallpaper-rot.jpg

picom --config ~/.config/picom/picom.conf -b


eval $(dbus-launch --sh-syntax --exit-with-session)
eval $(echo -n "" | gnome-keyring-daemon --unlock --components=secrets)

exec oxwm

