# Use AST Base image
FROM checkmarx/ast-cli:2.3.75@sha256:8c58724dddce18d2f02e4ebb34e02afaf981c112f9c7ca8d30fa6ab18717d502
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
