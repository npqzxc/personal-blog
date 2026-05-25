#!/bin/bash
set -e

mkdir -p /var/run/mysqld
chown mysql:mysql /var/run/mysqld

mkdir -p /var/log/supervisor

echo "Starting supervisord..."
exec /usr/bin/supervisord -c /app/repo/supervisord.conf
