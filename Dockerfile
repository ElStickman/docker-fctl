FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release \
    openssh-client \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://keys.formant.io/formant.pub.gpg | gpg --dearmor -o /usr/share/keyrings/formant-archive-keyring.gpg
RUN echo "deb [signed-by=/usr/share/keyrings/formant-archive-keyring.gpg] https://repo.formant.io/formant/debian jammy main" > /etc/apt/sources.list.d/formant.list

RUN apt-get update \
    && apt-cache search formant \
    && (apt-get install -y fctl || (echo 'fctl package not found in jammy repo' && exit 1)) \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /root/.ssh && printf '%s\n' \
    'Host *.formant' \
    '  ProxyCommand fctl port-forward $(echo %h | sed "s/\\.formant$//") -r 127.0.0.1 -p %p' \
    >> /root/.ssh/config

WORKDIR /work
CMD ["fctl", "init"]
