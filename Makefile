IMAGE_NAME ?= opencode
IMAGE_TAG  ?= latest
IMAGE      := $(IMAGE_NAME):$(IMAGE_TAG)

CONTAINERFILE ?= Containerfile

.PHONY: all build rebuild clean run shell

all: build

build:
	podman build \
		-t $(IMAGE) \
		-f $(CONTAINERFILE) \
		.

rebuild:
	podman build \
		--no-cache \
		-t $(IMAGE) \
		-f $(CONTAINERFILE) \
		.

clean:
	podman image rm -f $(IMAGE) || true

run:
	podman run --rm -it \
		--userns=keep-id \
		--cap-drop=ALL \
		--security-opt=no-new-privileges \
		-v $$(pwd):/workspace:Z \
		$(IMAGE)

shell:
	podman run --rm -it \
		--entrypoint /bin/sh \
		--userns=keep-id \
		-v $$(pwd):/workspace:Z \
		$(IMAGE)
