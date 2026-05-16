# Stage 1: build the Go binary inside a Go container
FROM --platform=linux/amd64 golang:alpine AS builder

WORKDIR /app

# Download dependencies first (cached layer — only re-runs when go.mod/go.sum change)
COPY go.mod go.sum ./
RUN go mod download

# Copy source and build a static binary for Linux
COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o server ./cmd/server

# Stage 2: copy only the binary into a zero-overhead base image
FROM --platform=linux/amd64 scratch

COPY --from=builder /app/server /server

EXPOSE 8080

ENTRYPOINT ["/server"]
