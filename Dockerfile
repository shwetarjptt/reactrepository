# Stage 1: Build the React app
FROM node:18 as build

WORKDIR /app

# Copy dependencies and install
COPY package.json yarn.lock ./
RUN yarn install

# Copy app source code and build
COPY . .
RUN yarn build

# Stage 2: Serve the build using NGINX
FROM nginx:alpine

# Remove default nginx website
RUN rm -rf /usr/share/nginx/html/*

# Copy build output from previous stage
COPY --from=build /app/build /usr/share/nginx/html

# Copy custom nginx config (optional)
# COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]

