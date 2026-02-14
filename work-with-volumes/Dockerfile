FROM node

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . /app

EXPOSE 2332

# * command with specification of the volume
# docker run -d -p 3233:2332 --rm --name feedback-app-2-lol 
# -v "/Users/wastardy/Documents/studying/docker/work-with-volumes/volume-saved:/app" new-docker-app:1

# * OR better one with no direct specification of home folder
# docker run -d -p 3233:2332 --rm --name feedback-app-2-lol 
# -v $(pwd):/app new-docker-app:1

# VOLUME ["/app/feedback"]

CMD ["node", "server.js"]