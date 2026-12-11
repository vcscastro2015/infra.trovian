FROM apache/activemq-classic:latest

LABEL maintainer="Trajetto"
LABEL description="ActiveMQ para Trovian"

# Variáveis de ambiente
ENV ACTIVEMQ_ADMIN_LOGIN=admin
ENV ACTIVEMQ_ADMIN_PASSWORD=admin

# Portas expostas
# 61616 - JMS
# 8161 - Web Console
EXPOSE 61616 8161

# Healthcheck
HEALTHCHECK --interval=30s --timeout=10s --retries=3 \
    CMD curl -f http://localhost:8161 || exit 1
