#!/bin/bash
# deploy.sh — Install and serve SPAR on Ubuntu with nginx
# Run once after cloning: sudo bash deploy.sh
# Re-run after git pull to update: sudo bash deploy.sh

set -e

APP_DIR="/var/www/spar-app"
NGINX_CONF="/etc/nginx/sites-available/spar"
NGINX_ENABLED="/etc/nginx/sites-enabled/spar"

echo "==> Updating package list..."
apt-get update -qq

echo "==> Installing nginx..."
apt-get install -y nginx

echo "==> Copying app files to $APP_DIR..."
mkdir -p "$APP_DIR"
cp index.html "$APP_DIR/index.html"

echo "==> Installing nginx config..."
cp nginx/spar.conf "$NGINX_CONF"

# Enable site, disable default if it exists
ln -sf "$NGINX_CONF" "$NGINX_ENABLED"
if [ -f /etc/nginx/sites-enabled/default ]; then
    rm /etc/nginx/sites-enabled/default
fi

echo "==> Testing nginx config..."
nginx -t

echo "==> Reloading nginx..."
systemctl enable nginx
systemctl reload nginx

echo ""
echo "✓ SPAR is live at http://$(hostname -I | awk '{print $1}')"
echo "  To update after a git pull, run: sudo bash deploy.sh"
