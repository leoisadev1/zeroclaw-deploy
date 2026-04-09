FROM ghcr.io/zeroclaw-labs/zeroclaw:debian

USER root

COPY config.template.toml /opt/zeroclaw/config.template.toml
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD ["daemon"]
