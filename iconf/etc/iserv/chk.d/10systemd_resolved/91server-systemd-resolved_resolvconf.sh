#!/bin/sh

if [ "$(dpkg-query -W -f='${db:Status-Status}' resolvconf 2>/dev/null)" = 'installed' ]; then
  cat <<'EOF'


Test "add systemd-resolved to resolvconf interface-order"
  grep -q ^systemd-resolved$ /etc/resolvconf/interface-order
  ---
  sed -i -E '/^# interface-order\(5\)/a\systemd-resolved' /etc/resolvconf/interface-order

Check /etc/resolvconf/update.d/systemd-resolved
ChPerm 0755 root:root /etc/resolvconf/update.d/systemd-resolved

Shell "update resolvconf"
  ! [ $REPAIR ] || resolvconf -u
EOF
fi

