FROM node:20

WORKDIR /usr/src/app

COPY package*.json ./

RUN npm install && npm install -g nodemon

COPY . .

CMD ["nodemon", "bin/www"]
