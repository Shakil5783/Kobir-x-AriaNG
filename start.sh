#!/bin/sh

set -e

PORT="${PORT:-8080}"

mkdir -p /data/downloads

echo "Starting aria2..."

aria2c \
    --enable-rpc=true \
    --rpc-listen-all=true \
    --rpc-listen-port=6800 \
    --rpc-allow-origin-all=true \
    --rpc-listen-all=true \
    --dir=/data/downloads \
    --continue=true \
    --max-concurrent-downloads=3 \
    --max-connection-per-server=4 \
    --save-session=/data/aria2.session \
    --input-file=/data/aria2.session \
    --save-session-interval=60 \
    --daemon=true

echo "Starting nginx on port ${PORT}..."

sed -i "s/listen 8080;/listen ${PORT};/" \
    /etc/nginx/conf.d/default.conf

exec nginx -g "daemon off;"
