FROM  siakhooi/devcontainer:base-ubuntu2604
LABEL org.opencontainers.image.url="https://github.com/siakhooi/devcontainer" \
      org.opencontainers.image.source="https://github.com/siakhooi/devcontainer" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.authors="Siak Hooi" \
      org.opencontainers.image.base.name="siakhooi/devcontainer:base-ubuntu2604" \
      org.opencontainers.image.title="siakhooi/devcontainer:dart" \
      org.opencontainers.image.description="Devcontainer for Dart development based on Ubuntu 26.04"

USER root

COPY --chown=root:root --chmod=755 bashrc.d /etc/devcontainer/bashrc.d
COPY --chown=root:root --chmod=644 check-binaries /etc/devcontainer/check-binaries
RUN chmod 755 /etc/devcontainer/check-binaries

RUN \
  # Install dart
    wget -qO- https://dl-ssl.google.com/linux/linux_signing_key.pub | gpg --dearmor -o /usr/share/keyrings/dart.gpg \
    && echo "deb [signed-by=/usr/share/keyrings/dart.gpg arch=$(dpkg --print-architecture)] https://storage.googleapis.com/download.dartlang.org/linux/debian stable main" > /etc/apt/sources.list.d/dart_stable.list \
    && apt-get update && apt-get install -y dart \
    && apt clean \
    && rm -rf /var/lib/apt/lists/*

USER maui

