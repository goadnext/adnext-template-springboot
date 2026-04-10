# adnext-template-springboot

A Spring Boot template project for **Adoptnext** microservices. Use this as the starting point when creating new service repositories — the scaffolding (build pipeline, Docker image, branch rules) is already in place.

---

## Table of Contents

- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Local Development](#local-development)
- [Building a Docker Image](#building-a-docker-image)
- [Makefile Reference](#makefile-reference)
- [API Endpoints](#api-endpoints)
- [Branching Strategy](#branching-strategy)

---

## Tech Stack

| Layer | Technology |
|---|---|
| Language | Java 17 |
| Framework | Spring Boot 3.4.4 |
| Build tool | Apache Maven 3.9 |
| Containerisation | Docker (multi-stage build) |

---

## Project Structure

```
adnext-template-springboot/
├── src/
│   ├── main/
│   │   ├── java/com/adoptnext/template/
│   │   │   ├── AdnextTemplateApplication.java   # Application entry point
│   │   │   └── controller/
│   │   │       └── HelloController.java          # REST controllers
│   │   └── resources/
│   │       └── application.properties            # App configuration
│   └── test/
│       └── java/com/adoptnext/template/
│           └── HelloControllerTest.java          # Unit / integration tests
├── .github/
│   └── branch-rules/
│       └── apply-rules.sh                        # GitHub Ruleset setup script
├── Dockerfile                                    # Multi-stage Docker build
├── Makefile                                      # Developer task shortcuts
└── pom.xml                                       # Maven project descriptor
```

---

## Prerequisites

Make sure the following are installed on your laptop before getting started:

| Tool | Minimum version | Check |
|---|---|---|
| Java JDK | 17 | `java -version` |
| Apache Maven | 3.9 | `mvn -version` |
| Docker Desktop | 24+ | `docker --version` |
| GNU Make | any | `make --version` |

---

## Local Development

### 1. Clone the repository

```bash
git clone https://github.com/goadnext/adnext-template-springboot.git
cd adnext-template-springboot
```

### 2. Run the application directly

```bash
make run
```

The application starts on **http://localhost:8080**.

### 3. Run tests

```bash
make test
```

### 4. Package the JAR (without running tests)

```bash
make build
```

The compiled JAR is placed in `target/adnext-template-springboot-*.jar`.

### 5. Clean build artifacts

```bash
make clean
```

---

## Building a Docker Image

The `Dockerfile` uses a **two-stage build**:

| Stage | Base image | Purpose |
|---|---|---|
| `builder` | `maven:3.9-eclipse-temurin-17` | Compiles source and produces the fat JAR |
| `runtime` | `eclipse-temurin:17-jre-alpine` | Minimal JRE image that runs the JAR |

This keeps the final image small — only the JRE and the packaged JAR are shipped, with no build tooling included.

### Build the image

```bash
make docker-build
```

This runs `docker build -t adnext-template-springboot:latest .`

### Run the container

```bash
make docker-run
```

The container binds port **8080** on your laptop to port **8080** inside the container.
Visit **http://localhost:8080/api/hello** to verify it is running.

### Stop the container

```bash
make docker-stop
```

### Full local workflow (build image then run)

```bash
make docker-build && make docker-run
```

---

## Makefile Reference

Run `make help` to print the quick reference at any time.

| Command | Description |
|---|---|
| `make build` | Compile and package the JAR (tests skipped) |
| `make test` | Run all unit and integration tests |
| `make run` | Start the app locally via `mvn spring-boot:run` |
| `make clean` | Delete `target/` and all build artifacts |
| `make docker-build` | Build the Docker image (`adnext-template-springboot:latest`) |
| `make docker-run` | Run the Docker container on port 8080 |
| `make docker-stop` | Stop the running Docker container |
| `make help` | List all available Makefile targets |

---

## API Endpoints

| Method | Path | Response |
|---|---|---|
| `GET` | `/api/hello` | `Hello! Adoptnext` |

Example:

```bash
curl http://localhost:8080/api/hello
# Hello! Adoptnext
```

---

## Branching Strategy

This project follows **Gitflow**.

| Branch | Purpose |
|---|---|
| `main` | Production-ready source of truth — protected, PR required |
| `develop` | Integration branch — protected, PR required |
| `feature/UWP-XXXXX` | New feature work (e.g. `feature/UWP-00123`) |
| `hotfix/UWP-XXXXX` | Production bug fixes (e.g. `hotfix/UWP-00456`) |
| `release/UWP-XXXXX` | Release preparation (e.g. `release/UWP-00789`) |

**Branch naming rules** are enforced via GitHub Rulesets. All branch names must match:

```
main | develop | feature/UWP-XXXXX | hotfix/UWP-XXXXX | release/UWP-XXXXX
```

where `XXXXX` is exactly five digits (0–9). Branches that do not match this pattern will be rejected by GitHub on push.

> To apply the rulesets on a new repository, authenticate with `gh auth login` and run:
> ```bash
> bash .github/branch-rules/apply-rules.sh
> ```
