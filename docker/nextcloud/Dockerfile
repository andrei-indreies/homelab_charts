ARG NEXTCLOUD_TAG=35.0.4-apache
FROM docker.io/library/nextcloud:${NEXTCLOUD_TAG}

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        $PHPIZE_DEPS \
        libsmbclient-dev \
        ffmpeg \
        libvips-tools \
        imagemagick \
    ; \
    pecl install smbclient inotify; \
    docker-php-ext-enable smbclient inotify; \
    php -m | grep -q smbclient; \
    php -m | grep -q inotify; \
    apt-get purge -y --auto-remove -o APT::AutoRemove::RecommendsImportant=false $PHPIZE_DEPS; \
    rm -rf /var/lib/apt/lists/* /tmp/pear

COPY zz-tuning.ini /usr/local/etc/php/conf.d/zz-tuning.ini
COPY mpm_prefork.conf /etc/apache2/mods-available/mpm_prefork.conf
