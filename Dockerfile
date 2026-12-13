# syntax=docker/dockerfile:1

FROM debian:bookworm-slim AS builder

RUN apt-get update \
 && apt-get install -y --no-install-recommends curl ca-certificates \
 && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://github.com/gohugoio/hugo/releases/download/v0.172.2/hugo_extended_0.172.2_linux-amd64.tar.gz \
  | tar -xz -C /usr/local/bin hugo

WORKDIR /src
COPY . .
RUN hugo --minify

FROM scratch
COPY --from=builder /src/public /public
