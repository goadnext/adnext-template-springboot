APP_NAME   := adnext-template-springboot
IMAGE_NAME := $(APP_NAME)
IMAGE_TAG  := latest
CONTAINER_PORT := 8080
HOST_PORT  := 8080

.PHONY: build test run clean docker-build docker-run docker-stop

## build: Compile and package the application (skips tests)
build:
	mvn package -DskipTests

## test: Run unit and integration tests
test:
	mvn test

## run: Run the application locally using Maven
run:
	mvn spring-boot:run

## clean: Remove build artifacts
clean:
	mvn clean

## docker-build: Build the Docker image using multi-stage Dockerfile
docker-build:
	docker build -t $(IMAGE_NAME):$(IMAGE_TAG) .

## docker-run: Run the application inside a Docker container
docker-run:
	docker run --rm --name $(APP_NAME) -p $(HOST_PORT):$(CONTAINER_PORT) $(IMAGE_NAME):$(IMAGE_TAG)

## docker-stop: Stop the running Docker container
docker-stop:
	docker stop $(APP_NAME) || true

## help: Show this help message
help:
	@echo "Usage: make [target]"
	@grep -E '^## ' Makefile | sed 's/## /  /'
