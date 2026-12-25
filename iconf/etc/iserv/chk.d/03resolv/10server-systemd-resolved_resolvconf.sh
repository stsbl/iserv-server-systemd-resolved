#!/bin/sh

if [ "$(dpkg-query -W -f='${db:Status-Status}' resolvconf 2>/dev/null)" = 'installed' ]; then
  cat <<'EOF'
# Increase timeout for slow TLS DNS queries
Insert /etc/resolvconf/resolv.conf.d/tail "timeout 10"
EOF
fi

