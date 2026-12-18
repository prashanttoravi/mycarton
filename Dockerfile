
# Use lightweight official Nginx image
FROM nginx:alpine

# Remove default Nginx website
RUN rm -rf /usr/share/nginx/html/*

# Copy the existing website files
COPY index.html /usr/share/nginx/html/index.html
COPY css/ /usr/share/nginx/html/css/
COPY fonts/ /usr/share/nginx/html/fonts/

# Add custom Nginx configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Render-compatible port
EXPOSE 10000

# Run Nginx in foreground
CMD ["nginx", "-g", "daemon off;"]
