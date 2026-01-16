FROM php:8.2-apache

# Install database drivers for MySQL and PostgreSQL
RUN apt-get update && apt-get install -y \
    libpq-dev \
    libonig-dev \
    && docker-php-ext-install pdo pdo_mysql pdo_pgsql mbstring

# Download Adminer Editor (latest stable version)
RUN curl -L https://www.adminer.org/static/download/4.17.1/adminer-4.17.1-editor-en.php -o /var/www/html/editor.php

# Copy customization file
COPY index.php /var/www/html/index.php

# Fix permissions
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80
