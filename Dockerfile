# syntax=docker/dockerfile:1

ARG NODE_VERSION=22
ARG WRITEFREELY_VERSION=0.1.2
ARG SUPERGATEWAY_VERSION=4.3.0

FROM node:${NODE_VERSION}-bookworm-slim
ARG WRITEFREELY_VERSION
ARG SUPERGATEWAY_VERSION

RUN apt-get update \
    && apt-get install -y --no-install-recommends python3 python3-venv ca-certificates curl \
    && rm -rf /var/lib/apt/lists/* \
    && python3 -m venv /opt/venv \
    && /opt/venv/bin/pip install --no-cache-dir "writefreely-mcp-server==${WRITEFREELY_VERSION}" \
    && npm install --global "supergateway@${SUPERGATEWAY_VERSION}" \
    && npm cache clean --force \
    && apt-get purge -y --auto-remove python3-venv

ENV PATH="/opt/venv/bin:${PATH}" \
    WRITEFREELY_BASE_URL="https://write.as" \
    WRITEFREELY_DEFAULT_LANGUAGE="en"
EXPOSE 8000
HEALTHCHECK --interval=30s --timeout=5s --retries=5 --start-period=30s \
    CMD curl -fsS http://127.0.0.1:8000/healthz || exit 1
ENTRYPOINT ["supergateway"]
CMD ["--stdio", "/opt/venv/bin/writefreely-mcp", "--outputTransport", "streamableHttp", "--host", "0.0.0.0", "--port", "8000", "--streamableHttpPath", "/mcp", "--stateful", "--healthEndpoint", "/healthz", "--healthCheck", "server", "--cors"]
