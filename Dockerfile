# 1. Base image
FROM debian:latest

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Update packages and install dependencies
# We combine update and install into one RUN to keep the image small
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# 4. Copy your application files (if any)
# COPY . . 

# 5. Define the default command to run when the container starts
CMD ["/bin/bash"]
