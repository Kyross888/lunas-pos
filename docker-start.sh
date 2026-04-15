#!/bin/bash
set -e

# Railway dynamically assigns a PORT — tell Apache to use it
PORT="${PORT:-80}"

# Overwrite ports.conf completely
echo "Listen ${PORT}" > /etc/apache2/ports.conf

# Update VirtualHost port in site config
sed -i "s/\${PORT}/${PORT}/g" /etc/apache2/sites-available/000-default.conf

# Append ServerName to suppress warning
echo "ServerName localhost" >> /etc/apache2/apache2.conf

# Set proper permissions for session storage
mkdir -p /var/lib/php/sessions
chown -R www-data:www-data /var/lib/php/sessions

echo "Starting Apache on port ${PORT}..."
exec apache2-foreground