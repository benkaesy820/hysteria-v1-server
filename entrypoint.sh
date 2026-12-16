#!/bin/sh
set -eu
mkdir -p /etc/hysteria
if [ ! -f /etc/hysteria/server.crt ] || [ ! -f /etc/hysteria/server.key ]; then
  openssl req -x509 -newkey rsa:2048 -nodes \
    -keyout /etc/hysteria/server.key -out /etc/hysteria/server.crt \
    -days 3650 -subj "/CN=hysteria" >/dev/null 2>&1
fi
LISTEN_PORT="${LISTEN_PORT:-5666}"
AUTH_USER="${AUTH_USER:-litron}"
AUTH_PASS="${AUTH_PASS:-litron}"
cat > /etc/hysteria/server.json <<CONF
{
  "listen": "0.0.0.0:${LISTEN_PORT}",
  "protocol": "udp",
  "cert": "/etc/hysteria/server.crt",
  "key": "/etc/hysteria/server.key",
  "obfs": "${AUTH_PASS}",
  "auth": {
    "mode": "password",
    "config": ["${AUTH_USER}"]
  },
  "up_mbps": 100,
  "down_mbps": 100,
  "disable_udp": false
}
CONF
echo "starting hysteria v1 on udp/${LISTEN_PORT} auth_user=${AUTH_USER}"
exec /usr/local/bin/hysteria server -c /etc/hysteria/server.json
