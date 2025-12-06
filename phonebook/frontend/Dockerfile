FROM node:20 AS build

WORKDIR /usr/src/app

COPY . .

RUN npm ci
RUN npm run build

FROM nginx:1.25

COPY --from=build /usr/src/app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
