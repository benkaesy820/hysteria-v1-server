FROM debian:12-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl openssl \
 && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL -o /usr/local/bin/hysteria \
      https://github.com/HyNetworks/hysteria/releases/download/v1.3.5/hysteria-linux-amd64 \
 && chmod +x /usr/local/bin/hysteria
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 5666/udp
ENTRYPOINT ["/entrypoint.sh"]
