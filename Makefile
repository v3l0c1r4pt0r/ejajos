IMAGE_NAME?=yocto-ampere

all: build run

build: .build

.build: Dockerfile
	docker build . -t $(IMAGE_NAME)
	touch $@

RUNNER=docker run --rm -it -v $(PWD):/work

run: build
	$(RUNNER) $(IMAGE_NAME)

dev: build
	$(RUNNER) --entrypoint /bin/bash $(IMAGE_NAME)

help:
	$(RUNNER) $(IMAGE_NAME) --help
