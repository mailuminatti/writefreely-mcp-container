# WriteFreely MCP container

Container image for the upstream [WriteFreely MCP server](https://github.com/laxmena/writefreely-mcp-server), wrapped with [Supergateway](https://github.com/supercorp-ai/supergateway) to expose Streamable HTTP. The image pins WRITEFREELY_VERSION to 0.1.2 and Supergateway to 4.3.0.

The server listens on port 8000, exposes MCP at /mcp and health at /healthz. Configure WRITEFREELY_BASE_URL for your WriteFreely instance (defaults to https://write.as). Set WRITEFREELY_ACCESS_TOKEN when using an authenticated account; provide credentials through your container manager's secrets or environment settings.

## Pull and run

~~~sh
docker pull ghcr.io/mailuminatti/writefreely-mcp-container:latest
docker run --rm -p 17731:8000 \
  -e WRITEFREELY_BASE_URL=https://write.example.com \
  -e WRITEFREELY_ACCESS_TOKEN="$WRITEFREELY_ACCESS_TOKEN" \
  ghcr.io/mailuminatti/writefreely-mcp-container:latest
~~~

Connect your MCP client to http://<host>:17731/mcp. Keep this endpoint on a trusted network or protect it with your reverse proxy before exposing it publicly.

## Docker Compose

~~~yaml
services:
  writefreely-mcp:
    image: ghcr.io/mailuminatti/writefreely-mcp-container:latest
    container_name: writefreely-mcp
    restart: unless-stopped
    ports:
      - "17731:8000"
    environment:
      WRITEFREELY_BASE_URL: ${WRITEFREELY_BASE_URL:-https://write.as}
      WRITEFREELY_ACCESS_TOKEN: ${WRITEFREELY_ACCESS_TOKEN}
      WRITEFREELY_DEFAULT_LANGUAGE: ${WRITEFREELY_DEFAULT_LANGUAGE:-en}
~~~

Store the token in Portainer's stack environment variables or secrets; do not commit it to the repository.

## Image publishing

GitHub Actions builds and publishes to GHCR on pushes to main and on v*.*.* tags. It publishes latest for main, the version tag for releases, and an immutable short-SHA tag for each build. The workflow uses the repository-scoped GITHUB_TOKEN.

## Build locally

~~~sh
docker build -t writefreely-mcp-container:local .
docker run --rm -p 17731:8000 \
  -e WRITEFREELY_BASE_URL=https://write.example.com \
  -e WRITEFREELY_ACCESS_TOKEN="$WRITEFREELY_ACCESS_TOKEN" \
  writefreely-mcp-container:local
~~~

Upstream project: [laxmena/writefreely-mcp-server](https://github.com/laxmena/writefreely-mcp-server) (MIT).
