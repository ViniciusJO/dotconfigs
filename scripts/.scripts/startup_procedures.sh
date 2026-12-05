#!/usr/bin/env sh

play /home/vinicius/.local/share/sounds/service-login.oga &> /dev/null &


systemctl --user import-environment DISPLAY XAUTHORITY
dbus-update-activation-environment --systemd DISPLAY XAUTHORITY
systemctl --user restart rotatron.service
