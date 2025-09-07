FROM ubuntu:24.04
LABEL description="RPi-Pico Development Environment"
LABEL maintainer="Levy Gabriel"

SHELL ["/bin/bash", "-c"]

ENV DEBIAN_FRONTEND=noninteractive

ENV TZ=UTC
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone
RUN apt-get update && apt-get install -y tzdata

# 1. Ubuntu depedencies
RUN apt-get -y update && \
	apt-get -y upgrade && \
	apt-get install --no-install-recommends -y \
    cmake \
    python3 \
    build-essential \
    gcc-arm-none-eabi \
    libnewlib-arm-none-eabi \
    libstdc++-arm-none-eabi-newlib \
    wget \
    git \
    python3-dev \
    python3-pip \
    python3-setuptools \
    python3-tk \
    python3-wheel \
    python3-venv \
    minicom

RUN apt-get clean -y && \
	apt-get autoremove --purge -y && \
	rm -rf /var/lib/apt/lists/*

RUN mkdir -p /root/pico
WORKDIR /root/pico

# 2. Install Pico SDK
RUN git clone --recurse-submodules https://github.com/raspberrypi/pico-sdk.git --depth=1
ENV PICO_SDK_PATH=/root/pico/pico-sdk

# 3. Install Pico Tools
RUN git clone https://github.com/raspberrypi/picotool.git --depth=1
RUN cd picotool && \
    mkdir build && \
    cd build && \
    cmake .. && \
    make && \
    make install

# 4. Build examples
RUN git clone -b master https://github.com/raspberrypi/pico-examples.git --depth=1
RUN cd pico-examples && \
    mkdir build && \
    cd build && \
    cmake .. && \
    make

CMD [ "/bin/bash" ]