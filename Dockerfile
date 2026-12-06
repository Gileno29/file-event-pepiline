
FROM python:3.14.4-slim

# Evita arquivos .pyc e mantém logs no stdout/stderr
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

WORKDIR /app

# Dependências de sistema
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Cria usuário sem privilégios administrativos
RUN groupadd --system app && \
    useradd --system --gid app --create-home app

# Instala dependências primeiro para aproveitar o cache
COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# Copia o código da aplicação
COPY --chown=app:app . .

# Executa como usuário não-root
USER app

# EXPOSE 8000

# Comando padrão - ajuste conforme seu projeto
CMD ["python", "main.py"]
