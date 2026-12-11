#!/usr/bin/env bash
v() { local o; o=$("$@" 2>/dev/null) && [ -n "$o" ] && echo "$o" || echo "?"; }

data=$(date +%d/%m/%Y)
fedora=$(. /etc/os-release && echo "$VERSION_ID")
kernel=$(uname -r)
gnome=$(v gnome-shell --version | awk '{print $NF}')
nvidia=$(v rpm -q --qf '%{VERSION}' xorg-x11-drv-nvidia)
zen=$(flatpak list --app --columns=application,version 2>/dev/null | awk '$1=="app.zen_browser.zen"{print $2}')
ansible=$(v rpm -q --qf '%{VERSION}' ansible-core)
commit=$(sudo sh -c 'git -C "$(ls -d /root/.ansible/pull/*/ | head -1)" rev-parse --short HEAD' 2>/dev/null)

echo "| $data | $fedora | $kernel | $gnome | $nvidia | ${zen:-?} | $ansible | ${commit:-?} |"
