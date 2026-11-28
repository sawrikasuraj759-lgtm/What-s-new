
FROM node:20-slim

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    git \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Create non-root user safely
RUN if ! getent passwd user > /dev/null; then \
      useradd -m user; \
    fi

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm config set allow-git all && npm install

# Copy project source
COPY . .

# Build frontend
RUN npm run build

ENV NODE_ENV=production

EXPOSE 3000 7860 8080

# Set permissions
RUN chown -R user:user /app

# Run as non-root user
USER user

# Start application
CMD ["npm", "start"]
