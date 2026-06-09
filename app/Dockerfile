# Stage 1: Install dependencies
# We use a separate "builder" stage so the final image doesn't contain pip cache
FROM python:3.12-slim AS builder

WORKDIR /app
COPY requirements.txt .

# Install packages into /install so we can copy them to the final stage
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

# Stage 2: Runtime image
# This is the actual image that runs — it's smaller because it has no build tools
FROM python:3.12-slim

# Security best practice: create and use a non-root user
# Running as root inside a container is a security risk
RUN addgroup --system appgroup && \
    adduser --system --ingroup appgroup appuser

WORKDIR /app

# Copy installed packages from builder stage
COPY --from=builder /install /usr/local

# Copy application code
COPY app.py .

# Switch to non-root user
USER appuser

# Environment variables with defaults
ENV PORT=5000 \
    APP_ENV=production \
    APP_VERSION=1.0.0

# Document which port the app listens on
EXPOSE 5000

# Use gunicorn (production WSGI server) instead of Flask's dev server
# --workers 2: handle 2 requests simultaneously
# --threads 2: 2 threads per worker
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "--workers", "2", \
     "--threads", "2", "--access-logfile", "-", "app:app"]

# Docker health check — Docker itself will monitor the container
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:5000/health')"