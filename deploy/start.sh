#!/bin/sh
set -e
PORT="${PORT:-8080}"
# Also listen on IPv6 (Railway's private network) when the container supports it
if [ -f /proc/net/if_inet6 ]; then IPV6="listen [::]:$PORT;"; else IPV6=""; fi
sed -e "s/__PORT__/$PORT/g" -e "s/__IPV6__/$IPV6/" /etc/nginx/site.conf.template > /etc/nginx/conf.d/default.conf
exec nginx -g 'daemon off;'
