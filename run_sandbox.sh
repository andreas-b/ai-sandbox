#!/bin/sh
set -eu

IMAGE="${OPENCODE_IMAGE:-opencode:latest}"
VOLUME="${OPENCODE_VOLUME:-opencode-data}"

#exec podman run --rm -it --userns=keep-id:uid=1000,gid=1000 --cap-drop=ALL -v "$(pwd):/workspace" -v "${VOLUME}:/home/node:U" --tmpfs /home/node/.local/share/opencode/snapshot -w /workspace "$IMAGE" "$@"

exec podman run --rm -it --userns=keep-id --user 1000:1000 --cap-drop=ALL --cap-add=DAC_OVERRIDE --cap-add=FOWNER -v "$(pwd):/workspace" -v "${VOLUME}:/home/node" -w /workspace "$IMAGE" "$@"