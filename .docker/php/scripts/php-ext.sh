# Install php-redis via PIE
echo "Installing redis extension..."
# phpredis 6.3.0 doesn't build on PHP 8.6 and corrupts the heap under ZTS
# (phpredis/phpredis#2976); the 8.6 fpm images are ZTS. Pin the 6.4.0 release
# candidate and move to 6.4.0 once it ships.
PHPREDIS_VERSION="${PHPREDIS_VERSION:-6.4.0RC3}"
pie install "phpredis/phpredis:${PHPREDIS_VERSION}"
docker-php-ext-enable redis

# Install opcache (built-in extension)
echo "Installing opcache..."
docker-php-ext-install opcache

# Install the php extensions needed by the app
echo "Installing core PHP extensions..."
# mbstring is no longer bundled in the official PHP 8.6 images (needs oniguruma).
docker-php-ext-install mbstring \
                       zip \
                       pdo_mysql \
                       ldap \
                       gd

echo "All PHP extensions installed successfully!"