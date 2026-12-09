FROM nginx:1.27-alpine

# Static site
COPY site/ /usr/share/nginx/html/

# Nginx listens on port 80 inside the container
EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \\
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
