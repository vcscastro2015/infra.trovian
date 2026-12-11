FROM mongo:7-jammy

LABEL maintainer="Trajetto"
LABEL description="MongoDB para Trovian"

# Variáveis de ambiente
ENV MONGO_INITDB_ROOT_USERNAME=trovian
ENV MONGO_INITDB_ROOT_PASSWORD=trovian123
ENV MONGO_INITDB_DATABASE=troviandb

# Porta exposta
EXPOSE 27017

# Healthcheck
HEALTHCHECK --interval=10s --timeout=5s --retries=5 \
    CMD mongosh --eval "db.adminCommand('ping')"
