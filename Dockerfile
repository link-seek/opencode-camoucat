FROM swr.cn-north-9.myhuaweicloud.com/link-seek/opencode-tools@sha256:f1d8bbc236539eeee9cdf63868303b5f6e38617be77a1afbd078c8e641fa1869
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
      xvfb fontconfig fonts-noto-cjk fonts-liberation2 libnss3 libgbm1 \
      libasound2t64 libatk-bridge2.0-0 libgtk-3-0 libx11-xcb1 libxcomposite1 \
      libxdamage1 libxrandr2 libxkbcommon0 python3-venv python3-pip ca-certificates \
    && rm -rf /var/lib/apt/lists/*
# Python driver：只用来 fetch/固定浏览器构建；日常驱动走官方 MCP
RUN python3 -m venv /opt/camoucat-venv \
    && /opt/camoucat-venv/bin/pip install --no-cache-dir "camoucat[geoip]" pillow \
    && /opt/camoucat-venv/bin/python -m camoucat fetch
# 官方 MCP server：npm 包 camoucat（camoucore）里的 `camoucat mcp`
RUN npm install -g camoucat@0.5.12 \
    && BIN="$(find /root/.cache/camoucat/browsers -type f -name camoucat-bin | head -1)" \
    && test -n "$BIN" \
    && ln -sf "$BIN" /usr/local/bin/camoucat-browser \
    && node --version \
    && npm cache clean --force && rm -rf /root/.npm
# 让 npm launcher 复用 Python 已 fetch 的浏览器，避免重复下载
ENV CAMOUCAT_EXECUTABLE_PATH=/usr/local/bin/camoucat-browser
COPY skills/ /root/.config/opencode/skills/
