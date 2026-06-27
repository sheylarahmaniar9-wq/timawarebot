FROM php:8.2-apache

# Install tool unzip di dalam server cloud
RUN apt-get update && apt-get install -y unzip

# Mengubah port internal Apache ke 8080 sesuai standar Render
RUN sed -ri -e 's!:80>!:8080>!g' /etc/apache2/sites-available/*.conf
RUN sed -ri -e 's!Listen 80!Listen 8080!g' /etc/apache2/ports.conf

# Salin semua file ZIP ke server
COPY . /var/www/html/
WORKDIR /var/www/html/

# Ekstrak semua file ZIP secara otomatis saat server dinyalakan
RUN unzip -o system.zip && unzip -o app.zip && unzip -o public.zip

# Atur agar root folder mengarah ke public (Standar CodeIgniter 4)
RUN sed -ri -e 's!/var/www/html!/var/www/html/public!g' /etc/apache2/sites-available/*.conf
RUN sed -ri -e 's!/var/www/html!/var/www/html/public!g' /etc/apache2/apache2.conf

EXPOSE 8080
