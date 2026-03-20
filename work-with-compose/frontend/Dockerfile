FROM node

ARG DEFAULT_PORT=3000

WORKDIR /app

COPY package.json .

RUN npm install

COPY . .

ENV FRONTEND_PORT $DEFAULT_PORT

EXPOSE $PORT

CMD [ "npm", "start" ]