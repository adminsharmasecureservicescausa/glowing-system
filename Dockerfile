FROM photostructure/server:2026.12.5

LABEL org.opencontainers.image.title="mediamanager" \
      org.opencontainers.image.description="Refreshed PhotoStructure for Servers image for sharmasecureservicesusa/mediamanager" \
      org.opencontainers.image.source="https://github.com/sharmasecureservicesusa/mediamanager"

EXPOSE 1787

HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
  CMD wget --quiet --output-document - "http://localhost:${PS_HTTP_PORT:-1787}/ping" >/dev/null || exit 1
