IMAGE_NAME?=yocto-ampere
HOST_UID:=$(shell id -u)
HOST_GID:=$(shell id -g)

all: build run

build: .build

.build: Dockerfile
	docker build . -t $(IMAGE_NAME) --build-arg UID=$(HOST_UID) --build-arg GID=$(HOST_GID)
	touch $@

RUNNER=docker run --rm -it -v $(PWD):/work

run: build
	$(RUNNER) $(IMAGE_NAME)

dev: build
	$(RUNNER) --entrypoint /bin/bash $(IMAGE_NAME)

help:
	$(RUNNER) $(IMAGE_NAME) --help
