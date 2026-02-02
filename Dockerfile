FROM ollama/ollama:latest

# Установка корпоративных сертификатов
COPY company-root-ca.crt /usr/local/share/ca-certificates/
RUN update-ca-certificates

# Настройка прокси
ENV HTTP_PROXY="http://proxy.company.com:3128"
ENV HTTPS_PROXY="http://proxy.company.com:3128"
ENV NO_PROXY="localhost,127.0.0.1,.internal.company.com"

RUN ollama pull gemma3:4b
