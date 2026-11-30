# Build stage
FROM golang:1.25.1-alpine AS builder

WORKDIR /app

# Install build dependencies and security updates
RUN apk update && apk upgrade --no-cache \
    && apk add --no-cache git ca-certificates

# Download Go dependencies
COPY go.mod go.sum ./
RUN go mod download

# Copy application source
COPY . .

# Build the Go application
RUN CGO_ENABLED=0 GOOS=linux go build \
    -ldflags="-s -w" \
    -o /app/server ./cmd/api

# Runtime stage
FROM alpine:3.22

# Update Alpine packages and install runtime dependencies
RUN apk update && apk upgrade --no-cache \
    && apk add --no-cache ca-certificates tzdata \
    && adduser -D -u 10001 appuser

WORKDIR /app

# Copy compiled application
COPY --from=builder /app/server .

# Run as non-root user
USER appuser

EXPOSE 8080

CMD ["./server"]
