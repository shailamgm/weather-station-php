FROM php:8.2-apache

# install the pdo extension to connect php to mysql
RUN docker-php-ext-install pdo_mysql

# configure apache to use the public folder
ENV APACHE_DOCUMENT_ROOT=/var/www/html/public

RUN sed -ri 's!/var/www/html!/var/www/html/public!g' \
    /etc/apache2/sites-available/000-default.conf

# working directory
WORKDIR /var/www/html

# copy the project
COPY . /var/www/html/

# apache server port
EXPOSE 80
