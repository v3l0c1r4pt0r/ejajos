FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Host packages commonly required by Yocto/OE builds, including:
# - chrpath, diffstat, rpcgen (requested)
# - build essentials and tooling needed by bitbake/kas workflows
RUN apt-get update && apt-get install -y --no-install-recommends \
    gawk \
    wget \
    git \
    diffstat \
    unzip \
    texinfo \
    gcc \
    build-essential \
    chrpath \
    socat \
    cpio \
    python3 \
    python3-pip \
    python3-pexpect \
    xz-utils \
    debianutils \
    iputils-ping \
    python3-git \
    python3-jinja2 \
    libegl1 \
    libsdl2-dev \
    xterm \
    file \
    locales \
    zstd \
    lz4 \
    rpcsvc-proto \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install kas for environment setup/build orchestration
RUN pip3 install --break-system-packages --no-cache-dir kas

RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# BitBake refuses to run as root; use an unprivileged default user.
ARG UID=1000
ARG GID=1000
RUN set -eux; \
    if getent group "${GID}" >/dev/null; then \
      GROUP_NAME="$(getent group "${GID}" | cut -d: -f1)"; \
    else \
      groupadd -g "${GID}" builder; \
      GROUP_NAME="builder"; \
    fi; \
    if getent passwd "${UID}" >/dev/null; then \
      USER_NAME="$(getent passwd "${UID}" | cut -d: -f1)"; \
      usermod -g "${GID}" "${USER_NAME}" || true; \
    else \
      useradd -m -u "${UID}" -g "${GID}" -s /bin/bash builder; \
      USER_NAME="builder"; \
    fi; \
    mkdir -p /home/"${USER_NAME}"; \
    chown -R "${UID}:${GID}" /home/"${USER_NAME}"

WORKDIR /work
USER ${UID}:${GID}

ENV SHELL=/bin/bash
ENTRYPOINT ["kas"]
CMD ["build"]
