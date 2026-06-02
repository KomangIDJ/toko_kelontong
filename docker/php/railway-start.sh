#!/bin/sh
set -e

export PORT="${PORT:-8080}"

envsubst '$PORT' < docker/nginx/railway.conf.template > /etc/nginx/sites-enabled/default

php artisan config:cache
php artisan view:cache

if [ "${RUN_MIGRATIONS:-true}" = "true" ]; then
    php artisan migrate --force
fi

php-fpm -D
exec nginx -g "daemon off;"
