# 1. Pull the official barebones Kali Linux rolling image
# This automatically handles ARM64 (Pi 5) or AMD64 (ThinkPad) architecture natively
FROM kalilinux/kali-rolling:latest

# 2. Add metadata for your engineering portfolio
LABEL maintainer="Aspiring Security Professional"
LABEL description="Custom Persistent Kali Security Workspace for Megacorp Simulations"

# 3. Suppress interactive menu prompts during installation 
# This prevents the build process from freezing waiting for keyboard input
ENV DEBIAN_FRONTEND=noninteractive

# 4. Update the package lists, install the Top 10 core tools, and clear caches to keep the image small
RUN apt-get update && apt-get install -y \
    kali-tools-top10 \
    iputils-ping \
    net-tools \
    curl \
    vim \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# 5. Set the default directory when stepping into the container terminal
WORKDIR /root

# 6. Specify the command that executes when the container spins up
CMD ["/bin/bash"]
