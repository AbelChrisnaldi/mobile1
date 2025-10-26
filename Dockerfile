# Gunakan image node versi 18
FROM node:18

# Set working directory
WORKDIR /app

# Salin package.json dan package-lock.json (jika ada)
COPY package*.json ./

# Install dependencies
RUN npm install -g expo-cli
RUN npm install

# Salin seluruh kode aplikasi
COPY . .

# Ekspos port Expo default
EXPOSE 19000 19001 19002

# Jalankan perintah start Expo
CMD ["expo", "start", "--tunnel"]
