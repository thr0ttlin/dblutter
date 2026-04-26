FROM debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
        gcc git make build-essential \
        python3 python3-pip cmake \
        libicu-dev libcapstone-dev pkg-config && \
    pip3 install pyelftools requests ninja setuptools capstone --break-system-packages && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN git clone https://github.com/worawit/blutter

ENTRYPOINT ["python3", "/app/blutter/blutter.py"]