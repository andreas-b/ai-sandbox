FROM docker.io/library/node:22-trixie

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
    # core
    git ripgrep fd-find curl jq bash ca-certificates \
    # c
    build-essential gdb pkg-config strace ltrace \
    # python
    python3 python3-pip python3-venv \
    # go
    golang \
 && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /home/node/.local/share/opencode \
             /home/node/.local/state/opencode \
             /home/node/.config/opencode \
             /home/node/.cache/opencode \
    && chown -R node:node /home/node

# fd alias (Debian quirk)
RUN ln -s /usr/bin/fdfind /usr/local/bin/fd

# open Code installieren
RUN npm install -g @opencode/cli
#RUN npm install -g opencode-ai
#\  && test -f /usr/lib/node_modules/opencode-ai/bin/.opencode

USER node

WORKDIR /workspace
ENV HOME=/home/node

ENTRYPOINT ["opencode"]