FROM ubuntu:22.04

# Install coturn and dependencies
RUN apt-get update && apt-get install -y \
    coturn \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy configuration file
COPY turnserver.conf /etc/coturn/turnserver.conf

# Create non-root user for coturn
RUN useradd -m -s /bin/bash turnserver || true

# Expose TURN ports
EXPOSE 3478/tcp 3478/udp 5349/tcp 5349/udp

# Start coturn
CMD ["turnserver", "-c", "/etc/coturn/turnserver.conf"]
