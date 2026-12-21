FROM  siakhooi/devcontainer:base-fedora45
LABEL org.opencontainers.image.url="https://github.com/siakhooi/devcontainer" \
      org.opencontainers.image.source="https://github.com/siakhooi/devcontainer" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.authors="Siak Hooi" \
      org.opencontainers.image.base.name="siakhooi/devcontainer:base-fedora45" \
      org.opencontainers.image.title="siakhooi/devcontainer:rpm45" \
      org.opencontainers.image.description="Devcontainer for RPM development based on Fedora 45"

USER root
RUN dnf -y update \
    && dnf -y install \
    # testing
    bats \
    # man page
    pandoc \
    # rpm packaging
    rpmdevtools rpmlint rpm-sign

COPY --chown=root:root --chmod=644 check-binaries /etc/devcontainer/check-binaries
RUN chmod 755 /etc/devcontainer/check-binaries

USER maui
