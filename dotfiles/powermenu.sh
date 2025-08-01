#!/bin/bash

options=" Shutdown\n Reboot\n Logout\n Suspend"

chosen=$(echo -e "$options" | rofi -dmenu -i -p "Power")

case "$chosen" in
    " Shutdown")
        systemctl poweroff
        ;;
    " Reboot")
        systemctl reboot
        ;;
    " Logout")
        i3-msg exit
        ;;
    " Suspend")
        systemctl suspend
        ;;
esac
