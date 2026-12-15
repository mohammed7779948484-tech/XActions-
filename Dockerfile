FROM node:24.24.0-trixie-slim

WORKDIR /app
ENV NODE_ENV=production \
    PUPPETEER_SKIP_DOWNLOAD=true \
    XACTIONS_HOME=/tmp/xactions

COPY xactions-source.tar.gz /tmp/xactions-source.tar.gz
RUN tar -xzf /tmp/xactions-source.tar.gz -C /app \
    && rm /tmp/xactions-source.tar.gz \
    && npm ci --omit=dev --omit=optional --workspaces=false --ignore-scripts --no-audit --no-fund \
    && npm cache clean --force

COPY --chmod=755 start.sh /app/start-mcp.sh
USER node
EXPOSE 10000
CMD ["/app/start-mcp.sh"]
