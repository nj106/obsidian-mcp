FROM node:24-alpine
# Floating @latest on purpose: the weekly scheduled rebuild in
# .github/workflows/build.yml (Mon 03:37 UTC, no-cache) re-runs this
# layer so supergateway / server-filesystem security fixes land
# without a manual pin bump. Do not pin exact versions here again
# unless the schedule is removed (pinned 4.2.1/2.1.0 sat stale from
# 2026-10-30 while 4.4.0/2.4.3 shipped, incl. a path-escape fix).
RUN npm install -g supergateway@latest @modelcontextprotocol/server-filesystem@latest \
    && npm cache clean --force
WORKDIR /app
COPY gateway.mjs /app/gateway.mjs
EXPOSE 8080
CMD ["node", "/app/gateway.mjs"]
