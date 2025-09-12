# Using Python with uv pre-installed
FROM ghcr.io/astral-sh/uv:python3.13-trixie-slim AS base

# Creating a non-root user and group with UID/GID 10101
RUN groupadd -g 1000 jobwin \
    && useradd -m -u 1000 -g jobwin jobwin

# Working directory permissions
WORKDIR /app
RUN chown jobwin:jobwin /app

# Non-root user
USER jobwin

# Project dependency installation
COPY --chown=jobwin:jobwin pyproject.toml uv.lock ./
RUN uv sync --locked

# Project files
COPY --chown=jobwin:jobwin . .

# Default Django port
EXPOSE 8000

# Django firing up
CMD ["uv", "run", "manage.py", "runserver", "0.0.0.0:8000"]
