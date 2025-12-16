# Stage 1: Build the Angular App
FROM node:20 AS build

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm install


COPY . .
RUN npm run build -- --configuration production

# Stage 2: Serve with Nginx
FROM nginx:alpine

# Copy built Angular app to Nginx's html directory
COPY --from=build /app/dist/webui /usr/share/nginx/html

# Copy custom nginx config (optional)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Expose port 4201
EXPOSE 4201

CMD ["nginx", "-g", "daemon off;"]
