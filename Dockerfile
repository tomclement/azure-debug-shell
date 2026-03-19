FROM mcr.microsoft.com/azure-cli:latest

# Network & connectivity: bind-utils(dig/nslookup), iproute(ss/ip),
# iputils(ping), nmap-ncat(nc), net-tools(netstat), mtr, nmap, tcpdump,
# traceroute, openssl
# Database clients: mariadb(mysql), postgresql(psql)
# Data: jq
# Utilities: bash, git, htop, lsof, nano, procps-ng, python3, strace, vim, zip
RUN tdnf install -y \
    bind-utils \
    curl \
    iproute \
    iputils \
    mtr \
    nmap-ncat \
    net-tools \
    nmap \
    openssl \
    tcpdump \
    traceroute \
    wget \
    mariadb \
    postgresql \
    jq \
    bash \
    git \
    htop \
    lsof \
    nano \
    procps-ng \
    python3 \
    python3-pip \
    strace \
    unzip \
    vim \
    zip \
    && tdnf clean all

# ── yq (YAML processor) ───────────────────────────────────────────────────────
ARG TARGETARCH=amd64
RUN YQ_ARCH=$([ "${TARGETARCH}" = "arm64" ] && echo "arm64" || echo "amd64") && \
    wget -qO /usr/local/bin/yq \
      "https://github.com/mikefarah/yq/releases/latest/download/yq_linux_${YQ_ARCH}" && \
    chmod +x /usr/local/bin/yq

# ── kubectl ───────────────────────────────────────────────────────────────────
RUN KUBECTL_VERSION=$(wget -qO- https://dl.k8s.io/release/stable.txt) && \
    wget -qO /usr/local/bin/kubectl \
      "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/${TARGETARCH}/kubectl" && \
    chmod +x /usr/local/bin/kubectl

# Keep the container alive for exec access
CMD ["tail", "-f", "/dev/null"]
