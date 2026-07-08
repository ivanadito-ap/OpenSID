FROM php:8.2-apache

# 1. Install system dependencies required by OpenSID PHP extensions
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libzip-dev \
    libtidy-dev \
    libcurl4-openssl-dev \
    libonig-dev \
    wget \
    tar \
    && rm -rf /var/lib/apt/lists/*

# 2. Configure and install required PHP extensions
# Note: json, iconv, mysqlnd, and fileinfo are built-in or automatically compiled in PHP 8.4
RUN docker-php-ext-configure gd --with-freetype --with-jpeg
RUN docker-php-ext-install -j$(nproc) \
    curl \
    exif \
    gd \
    mbstring \
    mysqli \
    pdo \
    pdo_mysql \
    tidy \
    zip

# 3. Disable sqlite3 as per OpenSID documentation
# RUN docker-php-ext-disable sqlite3 || true
RUN rm -f /usr/local/etc/php/conf.d/docker-php-ext-sqlite3.ini \
    && rm -f /usr/local/etc/php/conf.d/docker-php-ext-pdo_sqlite.ini || true

# 4. Download and Install ionCube Loader for PHP 8.2
RUN cd /tmp \
    && wget -q https://downloads.ioncube.com/loader_downloads/ioncube_loaders_lin_x86-64.tar.gz \
    && tar -xzf ioncube_loaders_lin_x86-64.tar.gz \
    # Move the PHP 8.4 loader to the PHP extensions directory
    && cp ioncube/ioncube_loader_lin_8.4.so $(php-config --extension-dir)/ \
    && rm -rf /tmp/ioncube*

# 5. Enable ionCube in PHP CLI and Apache
RUN echo "zend_extension=$(php-config --extension-dir)/ioncube_loader_lin_8.4.so" > /usr/local/etc/php/conf.d/00-ioncube.ini

# 6. Allow Apache to read OpenSID's .htaccess file
RUN sed -i '/<Directory \/var\/www\/>/,/<\/Directory>/ s/AllowOverride None/AllowOverride All/' /etc/apache2/apache2.conf

# 7. Enable Apache mod_rewrite (required for OpenSID routing)
RUN a2enmod rewrite

# 8. Setup Entrypoint to fix permissions on mounted volumes
COPY entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["apache2-foreground"]
