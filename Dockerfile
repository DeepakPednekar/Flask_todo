# Use multi-stage build if needed, or latest alpine for security updates
FROM python:3.11-alpine

# Set working directory
WORKDIR /app

# Install system dependencies - all in one call for efficiency
RUN apk add --no-cache \
    build-base \
    gcc \
    musl-dev \
    jpeg-dev \
    zlib-dev \
    freetype-dev \
    lcms2-dev \
    openjpeg-dev \
    tiff-dev

# Install Python dependencies
COPY requirements.txt ./requirements.txt
RUN pip install --no-cache-dir -r requirements.txt \
    && pip install --no-cache-dir gunicorn \
    && adduser -D -u 1000 appuser \
    && chown -R appuser:appuser /app

# Switch to non-root user for security
USER appuser

# Copy application code
COPY . .

# Run startup script (if exists) or fall back to gunicorn
# If you want to add pre-startup steps, modify startup.sh
CMD ["sh", "startup.sh"]