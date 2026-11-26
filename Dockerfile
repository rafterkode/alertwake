# syntax=docker/dockerfile:1
FROM python:3.12-slim AS base

# 1. Configuration système minimale pour fpdf2 (polices)
RUN apt-get update && apt-get install -y --no-install-recommends \
    fonts-noto-color-emoji \
    fonts-liberation \
    && rm -rf /var/lib/apt/lists/*

# 2. Environnement Python
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 3. Copie du code
COPY . .

# 4. Utilisateur non-root (sécurité)
RUN useradd -m -u 1000 alertwake
USER alertwake

# 5. Point d'entrée
ENTRYPOINT ["alertwake"]
CMD ["--help"]