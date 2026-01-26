FROM node:20-alpine AS build

WORKDIR /app

COPY package.json yarn.lock ./
RUN yarn install --frozen-lockfile

COPY . .

ENV VITE_SERVER_HOST='lunchlayout.ru'
ENV VITE_SERVER_PORT=3000
ENV VITE_SERVER_PROTOCOL='https'
ENV VITE_CLIENT_HOST='lunchlayout.ru'
ENV VITE_CLIENT_PORT=5000
ENV VITE_CLIENT_PROTOCOL='https'

RUN yarn build


FROM nginx:alpine

RUN rm -rf /usr/share/nginx/html/*

COPY --from=build /app/dist/ /usr/share/nginx/html/

COPY nginx.conf /etc/nginx/conf.d/default.conf

CMD ["nginx", "-g", "daemon off;"]
