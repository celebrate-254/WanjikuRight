# Use an official PHP + Apache image
FROM php:8.2-apache

# Enable Apache mod_rewrite (optional but recommended)
RUN a2enmod rewrite

# Copy your project files into the Apache server root directory
COPY . /var/www/html/

# Give correct permissions
RUN chown -R www-data:www-data /var/www/html

# Expose port 80
EXPOSE 80
