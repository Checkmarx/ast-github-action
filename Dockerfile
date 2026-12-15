# Use AST Base image
FROM checkmarx/ast-cli:2.3.73@sha256:a0dda4aa318f76304648548fcfb4677b61d81b7c67b517f54c9f2d6b6803acc7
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
