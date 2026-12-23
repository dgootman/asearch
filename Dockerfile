# syntax=docker/dockerfile:1

# Based on https://www.docker.com/blog/containerized-python-development-part-1/

ARG PYTHON_VERSION=3.12

FROM node:22-slim AS node-builder
WORKDIR /app
COPY package.json package-lock.json tsconfig.json webpack.config.js ./
COPY src/ src/
RUN npm ci && npm run build

FROM python:${PYTHON_VERSION}-slim
WORKDIR /app
COPY pyproject.toml uv.lock ./
RUN --mount=from=ghcr.io/astral-sh/uv:0.13.9,source=/uv,target=/bin/uv \
    uv sync --locked --no-dev --no-cache
ENV PATH="/app/.venv/bin:$PATH"
COPY --from=node-builder /app/dist/ dist/
COPY app.py .
EXPOSE 8000
CMD [ "uvicorn", "app:app", "--host", "0.0.0.0" ]
