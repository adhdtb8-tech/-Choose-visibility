FROM nginx:alpine
RUN sed -i 's/listen  *80;/listen 10000;/' /etc/nginx/conf.d/default.conf
COPY . /tmp/s
RUN cd /tmp/s && f=$(for x in index*.html; do echo "$(grep -o 'BUILD:[0-9]*' "$x" | head -1 | cut -d: -f2) $x"; done | sort -rn | head -1 | cut -d' ' -f2-) && cp "$f" /usr/share/nginx/html/index.html && cp "$(ls -t og*.jpg | head -1)" /usr/share/nginx/html/og.jpg
