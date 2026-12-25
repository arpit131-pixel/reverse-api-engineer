FROM node:22-bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive \
    PIP_NO_CACHE_DIR=1 \
    PYTHONUNBUFFERED=1 \
    PLAYWRIGHT_BROWSERS_PATH=/opt/ms-playwright \
    PATH=/opt/venv/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

RUN apt-get update && apt-get install -y --no-install-recommends \
      python3 python3-venv python3-pip ca-certificates curl git libatomic1 \
    && rm -rf /var/lib/apt/lists/*

RUN python3 -m venv /opt/venv

RUN /opt/venv/bin/pip install --upgrade pip \
 && /opt/venv/bin/pip install "reverse-api-engineer[manual,antigravity]"

RUN apt-get update \
 && /opt/venv/bin/python -m playwright install --with-deps chromium \
 && rm -rf /var/lib/apt/lists/*

RUN /usr/sbin/useradd -m -s /bin/bash rae \
 && mkdir -p /work /home/rae/.reverse-api /opt/ms-playwright \
 && chown -R rae:rae /work /home/rae /opt/ms-playwright
USER rae
WORKDIR /work

ENTRYPOINT ["reverse-api-engineer"]