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

WORKDIR /work

# Keep container ready for interactive use:
#   docker run --rm -it -v "$PWD":/work yocto-kas:latest bash
CMD ["bash"]
