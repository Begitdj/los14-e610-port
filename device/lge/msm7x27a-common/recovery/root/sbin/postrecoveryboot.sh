#!/sbin/sh

if [ -w /sys/class/leds/lcd-backlight/brightness ]; then
    echo 160 > /sys/class/leds/lcd-backlight/brightness
fi
exit 0
