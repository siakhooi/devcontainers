FROM  fedora:45
LABEL org.opencontainers.image.url="https://github.com/siakhooi/devcontainer" \
      org.opencontainers.image.source="https://github.com/siakhooi/devcontainer" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.authors="Siak Hooi" \
      org.opencontainers.image.base.name="fedora:45" \
      org.opencontainers.image.title="siakhooi/devcontainer:base-fedora45" \
      org.opencontainers.image.description="Base image for Fedora 45-based devcontainers"

ARG JQ_VERSION=1.8.1
ARG YQ_VERSION=4.55.1
ARG SHFMT_VERSION=3.15.0
ARG FZF_VERSION=0.76.0

RUN sed -i '/^tsflags=nodocs/d' /etc/dnf/dnf.conf \
    && dnf update -y \
    && dnf install -y ack tree zip git nano neovim make wget sudo git-lfs openssl unzip podman \
       shellcheck \
    && dnf install -y man-db man-pages \
    # ensure man pages are installed for these packages
    && dnf reinstall -y bash coreutils-common \
    && mandb \
    && dnf clean all

# use maui as user
RUN useradd -m -s /bin/bash maui \
    && echo "maui ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/maui \
    && chmod 0440 /etc/sudoers.d/maui

COPY --chown=root:root --chmod=755 bin/devcontainer-entrypoint.sh /usr/local/bin/devcontainer-entrypoint.sh
COPY --chown=root:root --chmod=755 bin/devcontainer-init-shell.sh /usr/local/bin/devcontainer-init-shell.sh
COPY --chown=root:root --chmod=755 bashrc.d /etc/devcontainer/bashrc.d
COPY --chown=root:root --chmod=644 check-binaries /etc/devcontainer/check-binaries
RUN chmod 755 /etc/devcontainer/check-binaries

RUN echo 'source /usr/local/bin/devcontainer-init-shell.sh' >> /home/maui/.bashrc
RUN echo 'source /usr/local/bin/devcontainer-init-shell.sh' >> /root/.bashrc

ADD --chown=root:root --chmod=755 https://github.com/jqlang/jq/releases/download/jq-${JQ_VERSION}/jq-linux-amd64 /usr/local/bin/jq
ADD --chown=root:root --chmod=755 https://github.com/mikefarah/yq/releases/download/v${YQ_VERSION}/yq_linux_amd64 /usr/local/bin/yq
ADD --chown=root:root --chmod=755 https://github.com/mvdan/sh/releases/download/v${SHFMT_VERSION}/shfmt_v${SHFMT_VERSION}_linux_amd64 /usr/local/bin/shfmt

RUN curl --proto '=https' --tlsv1.2 -sSf https://just.systems/install.sh | bash -s -- --to /usr/local/bin
RUN curl --proto '=https' --tlsv1.2 -sSf https://raw.githubusercontent.com/nektos/act/master/install.sh | sudo bash
RUN curl -fsSL https://raw.githubusercontent.com/rhysd/actionlint/main/scripts/download-actionlint.bash | bash -s -- latest /usr/local/bin
RUN curl -fsSL https://github.com/junegunn/fzf/releases/download/v${FZF_VERSION}/fzf-${FZF_VERSION}-linux_amd64.tar.gz | tar -xz -C /usr/local/bin

RUN curl -L -o /etc/yum.repos.d/siakhooi-rpms.repo https://siakhooi.github.io/rpms/siakhooi-rpms.repo \
    && dnf install -y siakhooi-devy siakhooi-json2table \
    && dnf clean all

RUN dnf install -y 'dnf-command(config-manager)' \
    && dnf config-manager addrepo --from-repofile=https://cli.github.com/packages/rpm/gh-cli.repo \
    && dnf install -y gh \
    && dnf clean all

RUN dnf config-manager addrepo --from-repofile https://download.docker.com/linux/fedora/docker-ce.repo \
    && dnf install -y docker-ce-cli docker-buildx-plugin docker-compose-plugin \
    && dnf clean all \
    && groupadd -f docker \
    && usermod -aG docker maui

USER maui
WORKDIR /workspaces

ENTRYPOINT [ "/usr/local/bin/devcontainer-entrypoint.sh" ]
