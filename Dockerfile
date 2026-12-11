# Use AST Base image
FROM checkmarx/ast-cli:2.3.74@sha256:66982b05a3fe64b27558a3115b9837312f04e5145343f13cc6abb2a9fd3c5239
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
