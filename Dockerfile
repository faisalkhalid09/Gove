# Use official PHP image with Apache
FROM php:8.1-apache

# Set working directory
WORKDIR /var/www/html

# Copy application files
COPY . .

# Create data directory and set permissions
RUN mkdir -p data && \
    chmod 755 data && \
    chown -R www-data:www-data /var/www/html && \
    find /var/www/html -type f -name "*.php" -exec chmod 644 {} \; && \
    find /var/www/html -type f -name "*.html" -exec chmod 644 {} \; && \
    find /var/www/html -type f -name "*.css" -exec chmod 644 {} \; && \
    find /var/www/html -type f -name "*.js" -exec chmod 644 {} \;

# Enable Apache mod_rewrite (if needed)
RUN a2enmod rewrite

# Expose port (Railway will handle this)
EXPOSE 80

# Start Apache in foreground
CMD ["apache2-foreground"]
