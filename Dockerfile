FROM ubuntu:24.04
MAINTAINER Ryan Cole <hello@ryanc.me>
SHELL ["/bin/bash", "-xo", "pipefail", "-c"]
WORKDIR /tmp

RUN \
    apt-get update && \
    apt-get install -y \
        xfonts-utils \
        fontconfig \
        wget \
        openssh-server \
        iproute2 \
        curl && \
    rm -rf /var/lib/apt/lists/*

ARG GWN_MANAGER_VERSION=1.1.28.27
ARG GWN_MANAGER_SHA=7e81c7e2e46af05b9d505bd88a681873
RUN \
    curl -o GWN_Manager-Ubuntu.tar.gz -sSL https://firmware.grandstream.com/GWN_Manager-${GWN_MANAGER_VERSION}-Ubuntu.tar.gz && \
    echo "${GWN_MANAGER_SHA}  GWN_Manager-Ubuntu.tar.gz" | md5sum -c - && \
    tar -xzf GWN_Manager-Ubuntu.tar.gz && \
    rm GWN_Manager-Ubuntu.tar.gz && \
    GWN_Manager-${GWN_MANAGER_VERSION}-Ubuntu/install && \
    rm -rf /tmp/GWN_Manager-${GWN_MANAGER_VERSION}-Ubuntu

COPY entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
EXPOSE 8443 10014
VOLUME ["/gwn/data"]
