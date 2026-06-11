FROM php:8.4-fpm

RUN apt-get update && apt-get install -y \
build-essential \
curl \
git \
nano \
zip \
unzip \
libpng-dev \
libjpeg62-turbo-dev \
libfreetype6-dev \
libonig-dev \
libxml2-dev \
libzip-dev \
libpq-dev

RUN docker-php-ext-install \
pdo \
pdo_mysql \
mbstring \
zip \
exif \
pcntl \
bcmath

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /var/www

COPY ./src /var/www

RUN chown -R www-data:www-data /var/www \
&& chmod -R 755 /var/www

EXPOSE 9000

CMD ["php-fpm"]
