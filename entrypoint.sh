#!/bin/sh
# Change ownership of the mounted volume to www-data
chown -R www-data:www-data /var/www/html

# Execute the main container command (Apache)
exec "$@"
