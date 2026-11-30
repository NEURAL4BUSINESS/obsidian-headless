FROM debian:bookworm-slim

ARG OBSIDIAN_VERSION=1.15.1
ENV DEBIAN_FRONTEND=noninteractive \
    HOME=/config

RUN apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates curl xvfb dbus-x11 fonts-dejavu-core \
      libnss3 libatk1.0-0 libatk-bridge2.0-0 libcups2 libdrm2 libgbm1 \
      libgtk-3-0 libasound2 libxcomposite1 libxdamage1 libxrandr2 \
      libxkbcommon0 libpango-1.0-0 libcairo2 libxfixes3 libxext6 \
      libx11-xcb1 libxss1 libxtst6 \
    && curl -fsSL -o /tmp/obsidian.deb \
      "https://github.com/obsidianmd/obsidian-releases/releases/download/v${OBSIDIAN_VERSION}/obsidian_${OBSIDIAN_VERSION}_amd64.deb" \
    && apt-get install -y /tmp/obsidian.deb \
    && rm -rf /tmp/obsidian.deb /var/lib/apt/lists/*

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 27123
ENTRYPOINT ["/entrypoint.sh"]
