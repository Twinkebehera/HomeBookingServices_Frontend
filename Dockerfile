FROM node:18
WORKDIR /app

# Copy package.json and install dependencies
COPY package*.json ./
RUN npm install

# Copy all source files
COPY . .

# Expose Vite dev server port
EXPOSE 5173

# Run Vite dev server and listen on all network interfaces
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]
