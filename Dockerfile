# Stage 1: Build the custom Caddy binary
FROM caddy:builder AS builder

RUN xcaddy build \
    --with github.com/lucaslorentz/caddy-docker-proxy/v2 \
    --with github.com/caddy-dns/cloudflare

# Stage 2: Create the final image
FROM caddy:latest

# Copy the custom binary from the builder stage
COPY --from=builder /usr/bin/caddy /usr/bin/caddy

# caddy-docker-proxy needs to run with specific arguments
CMD ["caddy", "docker-proxy"]
