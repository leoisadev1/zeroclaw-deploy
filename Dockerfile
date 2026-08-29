FROM ghcr.io/zeroclaw-labs/zeroclaw:debian

USER root

# Railway injects PORT. Do not pin ZEROCLAW_GATEWAY_PORT here or the
# proxy port and the process port drift. The entrypoint already uses $PORT.
ENV ZEROCLAW_PROVIDER=openrouter

COPY config.template.toml /opt/zeroclaw/config.template.toml
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD ["daemon"]
