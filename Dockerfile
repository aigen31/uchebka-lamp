FROM wordpress:php8.4-apache@sha256:50ee6181ee60b508c834c4015430ab49b435d1169b44685806ff1d07b98c1108

RUN apt-get update && apt-get install -y \
imagemagick \
ghostscript \
libzip-dev \
unzip \
&& docker-php-ext-install zip

RUN pecl install xdebug \
&& docker-php-ext-enable xdebug

RUN a2enmod ssl

COPY conf/custom.ini $PHP_INI_DIR/conf.d/

COPY conf/xdebug.ini /usr/local/etc/php/conf.d/xdebug.ini

COPY conf/policy.xml /etc/ImageMagick-6/policy.xml

COPY conf/apache2/server.evgenybil.site.ssl.conf /etc/apache2/sites-enabled/
