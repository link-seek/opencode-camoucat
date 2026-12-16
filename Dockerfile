FROM swr.cn-north-9.myhuaweicloud.com/link-seek/opencode-tools@sha256:f1d8bbc236539eeee9cdf63868303b5f6e38617be77a1afbd078c8e641fa1869
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
      xvfb fontconfig fonts-noto-cjk fonts-liberation2 libnss3 libgbm1 \
      libasound2t64 libatk-bridge2.0-0 libgtk-3-0 libx11-xcb1 libxcomposite1 \
      libxdamage1 libxrandr2 libxkbcommon0 python3-venv python3-pip ca-certificates \
    && rm -rf /var/lib/apt/lists/*
RUN python3 -m venv /opt/camoucat-venv \
    && /opt/camoucat-venv/bin/pip install --no-cache-dir "camoucat[geoip]" pillow \
    && /opt/camoucat-venv/bin/python -m camoucat fetch
COPY skills/ /root/.config/opencode/skills/
