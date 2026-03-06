# Minimal Python 3.12 image
FROM python:3.12-slim

# Avoid interactive prompts during package install
ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies in one layer
RUN apt-get update && apt-get install -y --no-install-recommends \
    git build-essential curl wget \
    && rm -rf /var/lib/apt/lists/*

# Upgrade pip globally
RUN pip install --upgrade pip

# Create working directory
WORKDIR /app

# Clone SpinSight repo
RUN git clone https://github.com/bretglun/SpinSight.git /app/SpinSight

# Install SpinSight globally
RUN pip install /app/SpinSight

# Create entrypoint script
RUN cat <<"EOF" > ./entrypoint.sh
#!/usr/bin/env bash
set -e

# Start SpinSight in background
spinsight "$@" &
SERVER_PID=$!
sleep 10

# Trigger phantom preparation
echo "Triggering phantom preparation"
curl --silent -o /dev/null http://localhost:80/

wait $SERVER_PID
EOF

RUN chmod +x ./entrypoint.sh

# Expose the default SpinSight port
EXPOSE 80

# Runtime-only environment variables
ENV BOKEH_ALLOW_WS_ORIGIN="*"

ENTRYPOINT ["./entrypoint.sh"]
CMD ["--url", "localhost", "--port", "80", "--mode", "dark"]
