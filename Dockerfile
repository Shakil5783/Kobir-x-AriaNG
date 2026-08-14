FROM nginx:alpine

RUN apk add --no-cache aria2 curl unzip

RUN mkdir -p /usr/share/nginx/html \
    && curl -fL \
    https://github.com/mayswind/AriaNg/releases/download/1.3.13/AriaNg-1.3.13.zip \
    -o /tmp/ariang.zip \
    && unzip -q /tmp/ariang.zip -d /tmp/ariang \
    && cp -r /tmp/ariang/* /usr/share/nginx/html/ \
    && rm -rf /tmp/ariang /tmp/ariang.zip

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY start.sh /start.sh

RUN chmod +x /start.sh \
    && mkdir -p /data/downloads

CMD ["/start.sh"]
