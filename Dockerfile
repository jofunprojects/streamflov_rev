# Gunakan image Node.js versi 22 (Debian-based)
FROM node:22-slim

# Install ffmpeg + build tools untuk sqlite3
RUN apt-get update && apt-get install -y \
    ffmpeg \
    python3 \
    make \
    g++ \
    libsqlite3-dev \
    && rm -rf /var/lib/apt/lists/*

# Set environment
ENV NODE_ENV=production

# Set working directory
WORKDIR /app

# Copy package.json
COPY package.json ./

# Install dependencies (sqlite3 dibuild dari source)
RUN npm install --build-from-source=sqlite3 --production

# Copy seluruh source code
COPY . .

# Buat folder yang dibutuhkan
RUN mkdir -p db logs public/uploads/videos public/uploads/thumbnails

# Expose port (default 7575)
EXPOSE 7575

# Jalankan aplikasi
CMD ["npm", "start"]
