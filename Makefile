PROJECT_NAME = api-validator-php
.PHONY: build test clean test
build:
	$(if $(PHP_VERSION),,$(error PHP_VERSION make variable needs to be set))
	docker buildx build --build-arg=PHP_VERSION=$(PHP_VERSION) -t $(PROJECT_NAME):$(PHP_VERSION) .

lint: build
	docker run --rm $(PROJECT_NAME):$(PHP_VERSION) bash -c 'vendor/bin/phpcs --standard=phpcs.xml.dist --warning-severity=0 -p spec/ src/ test/'

test: build lint
	docker run --rm $(PROJECT_NAME):$(PHP_VERSION) bash -c './project_tests.sh'

test-8.3:
	@$(MAKE) PHP_VERSION=8.3 test
test-8.4:
	@$(MAKE) PHP_VERSION=8.4 test
test-8.5:
	@$(MAKE) PHP_VERSION=8.5 test

test-all: test-8.3 test-8.4 test-8.5
