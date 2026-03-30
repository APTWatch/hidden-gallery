FROM php:8.2-apache

WORKDIR /var/www/html

COPY src/ /var/www/html/


RUN echo 'MMDC{flag_retrieved_by_upload}' > /var/www/html/flag

RUN mkdir -p /var/www/html/uploads \
    && chown -R www-data:www-data /var/www/html/uploads

EXPOSE 80
