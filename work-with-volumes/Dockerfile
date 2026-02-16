FROM node


WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . /app

# * build args - like variable declaration to avoid magic values in the code
# ! due to layers caching, if you change the value of the arg, it will not trigger the whole build process, 
# ! but only the layers that are after the arg declaration. that's why its better to declare args above the 
# ! layers that use them, to avoid unnecessary rebuilds.
ARG DEFAULT_PORT=2332

ENV PORT $DEFAULT_PORT

EXPOSE $PORT

# * command with specification of the volume
# docker run -d -p 3233:2332 --rm --name feedback-app-2-lol 
# -v "/Users/wastardy/Documents/studying/docker/work-with-volumes/volume-saved:/app" new-docker-app:1

# * OR better one with no direct specification of home folder
# docker run -d -p 3233:2332 --rm --name feedback-app-2-lol 
# -v $(pwd):/app new-docker-app:1

# VOLUME ["/app/feedback"]

CMD ["node", "server.js"]