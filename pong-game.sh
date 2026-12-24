#!/bin/bash
set -ex

# Install Apache and Git
dnf install -y httpd git

# Deploy Pong Game
TEMP_DIR=$(mktemp -d)
git clone --depth 1 https://github.com/atulkamble/pong-game.git "$TEMP_DIR"
cp -r "$TEMP_DIR"/* /var/www/html/
rm -rf "$TEMP_DIR"

# Configure permissions
chown -R root:apache /var/www/html
chmod -R 755 /var/www/html

# Start and enable Apache
systemctl enable --now httpd

# Verify deployment
curl -f http://localhost

echo "Deployment completed successfully"
