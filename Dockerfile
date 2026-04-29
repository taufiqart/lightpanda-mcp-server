FROM lightpanda/browser:nightly

USER root

# Install Node.js and npm
RUN apt-get update && \
    apt-get install -y nodejs npm && \
    rm -rf /var/lib/apt/lists/*

# Copy entrypoint script
COPY entrypoint.sh /home/lightpanda/entrypoint.sh
RUN chmod +x /home/lightpanda/entrypoint.sh
RUN chown lightpanda:lightpanda /home/lightpanda/entrypoint.sh

USER lightpanda

# Set the working directory
WORKDIR /home/lightpanda

# Expose ports (9222 for DevTools, 8000 for Supergateway)
EXPOSE 9222 9221

# Run the entrypoint script using tini (inherited from base image)
CMD ["/bin/sh", "/home/lightpanda/entrypoint.sh"]
