# Python Source Build with Docker

Build a Python interpreter from source using Docker on Rocky Linux 9.5.

## Prerequisites

- Docker
- Git

## Quick Start

Build the Docker image:
```bash
docker build -t python-from-source .
```

Run the container:
```bash
docker run -it python-from-source python --version
```

## Build Options

Common Python configure flags:

```bash
# Optimized build (recommended for production)
./configure --enable-optimizations --prefix=/usr/local

# Debug build
./configure --with-pydebug --prefix=/usr/local

# Shared library build
./configure --enable-shared --prefix=/usr/local
```

## Usage

Run Python interactively:
```bash
docker run -it python-from-source python
```

Run a Python script:
```bash
docker run -v $(pwd):/app python-from-source python /app/<your-script>.py
```

## Resources

- [Python Build Guide](https://devguide.python.org/getting-started/setup-building/)
- [Rocky Linux 9.5 Docs](https://docs.rockylinux.org/)
