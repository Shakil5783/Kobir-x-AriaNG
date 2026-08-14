FROM nginx:alpine

RUN apk add --no-cache \
    aria2 \
    curl

# Download AriaNG release
RUN mkdir -p /usr/share/nginx/html \
    && curl -L \
    https://github.com/mayswind/AriaNg/releases/latest/download/AriaNg-1.3.10.zip \
    -o /tmp/ariang.zip \
    && unzip /tmp/ariang.zip -d /tmp/ariang \
    && cp -r /tmp/ariang/* /usr/share/nginx/html/ \
    && rm -rf /tmp/ariang /tmp/ariang.zip

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY start.sh /start.sh

RUN chmod +x /start.sh \
    && mkdir -p /data/downloads

EXPOSE 8080

CMD ["/start.sh"]
