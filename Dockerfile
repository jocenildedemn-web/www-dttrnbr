
FROM php:8.3-apache

# Habilita módulos do Apache
RUN a2enmod rewrite

# Define a pasta pública
WORKDIR /var/www/html

# Copia todos os arquivos e subpastas
COPY . /var/www/html/

# Ajusta permissões
RUN chown -R www-data:www-data /var/www/html

# Porta HTTP
EXPOSE 80

CMD ["apache2-foreground"]
