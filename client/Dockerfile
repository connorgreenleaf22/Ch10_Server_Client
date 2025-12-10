FROM ubuntu:22.04

RUN apt-get update \
    && apt-get install -y tcpdump curl iproute2 \
    && rm -rf /var/lib/apt/lists/*

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

CMD ["/entrypoint.sh"]
