# Use Node.js LTS Alpine image for smaller footprint
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy package files first for better layer caching
COPY package*.json ./

# Install production dependencies only
RUN npm install --production

# Copy application source code
COPY . .

# Create store directory for QR code storage
RUN mkdir -p /app/store

# Expose the application port
EXPOSE 3000

# Run the application
CMD ["node", "index.js"]
