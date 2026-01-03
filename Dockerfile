FROM nginx:1.25-alpine

# Remove default nginx static files
RUN rm -rf /usr/share/nginx/html/*

# Copy website files
COPY website/ /usr/share/nginx/html/

# Expose nginx port
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
# Here CMD starts the Nginx server in the foreground.
# CMD Runs the Nginx server in the foreground. beacause Deployment platforms often expect the main process to run in the foreground to manage the container lifecycle effectively.
# if CMD were to run Nginx in the background, the container would exit immediately after starting, as there would be no foreground process to keep it alive.
# That's why we use "daemon off;" to ensure Nginx runs in the foreground.
# -g is used to specify global directives.
# This Dockerfile sets up an Nginx server to serve static files from the 'website' directory.

docker build -t calendar-2026 .
docker tag calendar-2026:latest <your_dockerhub_username>/calendar-2026:latest
docker push <your_dockerhub_username>/calendar-2026:latest
