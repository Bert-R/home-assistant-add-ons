FROM ghcr.io/home-assistant/base-debian:trixie-2026.12.0

LABEL maintainer="Bert Roos"

ARG BUILD_ARCH
ARG FILEBEAT_VERSION=9.6.0

# The journald input reads the journal through journalctl, which is part of systemd
RUN apt-get update && \
    apt-get install -y --no-install-recommends systemd && \
    rm -rf /var/lib/apt/lists/*

COPY run.sh /
RUN chmod a+x /run.sh

RUN FILEBEAT_ARCH="${BUILD_ARCH}"; \
    if [ "${BUILD_ARCH}" = "aarch64" ]; then FILEBEAT_ARCH="arm64"; fi; \
    if [ "${BUILD_ARCH}" = "amd64" ]; then FILEBEAT_ARCH="x86_64"; fi; \
    FILEBEAT_TARBALL="filebeat-${FILEBEAT_VERSION}-linux-${FILEBEAT_ARCH}.tar.gz"; \
    cd /tmp && \
    curl -fsSL -O "https://artifacts.elastic.co/downloads/beats/filebeat/${FILEBEAT_TARBALL}" && \
    curl -fsSL -O "https://artifacts.elastic.co/downloads/beats/filebeat/${FILEBEAT_TARBALL}.sha512" && \
    sha512sum -c "${FILEBEAT_TARBALL}.sha512" && \
    tar xzf "${FILEBEAT_TARBALL}" && \
    rm "${FILEBEAT_TARBALL}" "${FILEBEAT_TARBALL}.sha512" && \
    mv "filebeat-${FILEBEAT_VERSION}-linux-${FILEBEAT_ARCH}" /filebeat && \
    cp /filebeat/filebeat /usr/bin

WORKDIR /filebeat/

CMD [ "/run.sh" ]
