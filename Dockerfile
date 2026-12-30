# Use AST Base image
FROM checkmarx/ast-cli:2.3.76@sha256:964bf86ff0014f4c6c6a1c3c458adff6f41a5a350f19d03a57c4385ce3388761
# Docker actions must be run by the default Docker user (root).
USER root

# Copy the entrypoint script and properties used for the action
COPY entrypoint.sh /app/entrypoint.sh
COPY scripts /app/scripts/
COPY cleanup.sh /app/cleanup.sh

RUN chmod +x /app/entrypoint.sh \
    && chmod +x /app/cleanup.sh \
    && chmod +x /app/scripts/


HEALTHCHECK NONE
