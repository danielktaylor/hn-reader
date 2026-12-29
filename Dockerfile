# syntax=docker/dockerfile:1

# Build for the target platform without needing emulation: the SQLite driver
# is pure Go, so CGO can stay disabled while cross-compiling.
FROM --platform=$BUILDPLATFORM golang:1.27-trixie AS build

ARG TARGETOS
ARG TARGETARCH

WORKDIR /src

# Download modules in a separate layer so they are only re-fetched when the
# module files change.
COPY go.mod go.sum ./
RUN --mount=type=cache,target=/go/pkg/mod \
    go mod download

COPY . .

RUN --mount=type=cache,target=/go/pkg/mod \
    --mount=type=cache,target=/root/.cache/go-build \
    CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH \
    go build -trimpath -ldflags="-s -w" -o /out/hn-reader .

FROM debian:trixie-slim

# ca-certificates is needed for HTTPS requests; wget is used by the Compose
# health check.
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    ca-certificates \
    wget && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY --from=build /out/hn-reader /app/hn-reader
COPY templates /app/templates
COPY static /app/static

EXPOSE 8080
ENV PORT=8080

CMD ["/app/hn-reader"]
