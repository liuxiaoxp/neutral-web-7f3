FROM alpine:3.20
RUN apk add --no-cache curl unzip && curl -fsSL -o /tmp/x.zip https://github.com/XTLS/Xray-core/releases/download/v25.8.3/Xray-linux-64.zip && unzip -o /tmp/x.zip -d /usr/local/bin && chmod +x /usr/local/bin/xray && rm /tmp/x.zip
COPY run.sh /run.sh
RUN chmod +x /run.sh
CMD ["/run.sh"]
