FROM debian:stable-slim
RUN apt-get update && \
    apt-get install -y --no-install-recommends g++ gcc gdb make python3 python3-pip time valgrind && \
    pip install --break-system-packages --no-cache-dir networkx treeswift && \
    apt-get autoremove --purge -y && \
    rm -rf /var/lib/apt/lists/*
