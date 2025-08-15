#!/bin/bash

# Railway Deployment Script for Apex MAC Website
echo "Starting deployment preparation..."

# Create data directory if it doesn't exist
mkdir -p data
chmod 755 data

# Ensure proper permissions for web files
find . -name "*.php" -exec chmod 644 {} \;
find . -name "*.html" -exec chmod 644 {} \;
find . -name "*.css" -exec chmod 644 {} \;
find . -name "*.js" -exec chmod 644 {} \;

echo "Deployment preparation complete!"
echo "PHP version: $(php -v | head -n 1)"
echo "Starting PHP server..."

# Start the PHP built-in server
php -S 0.0.0.0:$PORT -t .
