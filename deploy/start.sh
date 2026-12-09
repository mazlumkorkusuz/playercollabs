#!/bin/sh
set -e
PORT="${PORT:-8080}"
# Also listen on IPv6 (Railway's private network) when the container supports it
if [ -f /proc/net/if_inet6 ]; then IPV6="listen [::]:$PORT;"; else IPV6=""; fi
# /t is forwarded to the dashboard; nginx needs the container's DNS server to look its host up
TRACKING_HOST="${TRACKING_HOST:-uniquenpcmarketing.com}"
RESOLVER="$(awk '/^nameserver/ { print $2; exit }' /etc/resolv.conf)"
case "$RESOLVER" in
  "") RESOLVER="1.1.1.1" ;;
  *:*) RESOLVER="[$RESOLVER]" ;;
esac
sed -e "s/__PORT__/$PORT/g" -e "s/__IPV6__/$IPV6/" -e "s/__RESOLVER__/$RESOLVER/" -e "s/__TRACKING_HOST__/$TRACKING_HOST/" /etc/nginx/site.conf.template > /etc/nginx/conf.d/default.conf
exec nginx -g 'daemon off;'
