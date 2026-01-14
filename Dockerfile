# ==============================
# BUILD STAGE
# ==============================
FROM golang:1.22-alpine AS builder

WORKDIR /app

# Install CA certs (needed for Mongo driver & HTTPS)
RUN apk add --no-cache ca-certificates

# Copy go module files first (better caching)
COPY app/go.mod app/go.sum ./
RUN go mod download

# Copy application source code
COPY app/ .

# Build statically linked binary
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o muchtodo

# ==============================
# RUNTIME STAGE
# ==============================
FROM gcr.io/distroless/base-debian12

WORKDIR /app

# Copy binary from builder
COPY --from=builder /app/muchtodo /app/muchtodo

# App runs on port 3000
EXPOSE 3000

# Health check (container-level)
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s \
  CMD ["./muchtodo", "--healthcheck"] || exit 1

# Run as non-root user (security best practice)
USER nonroot:nonroot

# Start application
ENTRYPOINT ["/app/muchtodo"]