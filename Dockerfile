FROM nginx:alpine
RUN sed -i 's/listen  *80;/listen 10000;/' /etc/nginx/conf.d/default.conf
COPY ["index 6.html", "/usr/share/nginx/html/index.html"]
COPY ["og 3.jpg", "/usr/share/nginx/html/og.jpg"]
