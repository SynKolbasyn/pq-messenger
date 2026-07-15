FROM debian:stable-slim AS base

RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get full-upgrade -y && \
    apt-get install -y locales && \
    sed -i -e 's/# en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen && \
    locale-gen && \
    update-locale LANG=en_US.UTF-8

ENV LANG=en_US.UTF-8 \
    LANGUAGE=en_US:en \
    LC_ALL=en_US.UTF-8

RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get full-upgrade -y && \
    apt-get install -y \
    sudo \
    git \
    libc6-dev \
    clang-19 \
    clang++-19 \
    lld-19 \
    lldb-19 \
    clangd-19 \
    clang-tidy-19 \
    clang-format-19 \
    cmake \
    ninja-build \
    pkg-config \
    libavcodec-dev \
    libavdevice-dev \
    libunistring-dev \
    libdeflate-dev \
    doctest-dev \
    pandoc && \
    useradd -m developer && \
    echo "developer ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

USER developer
