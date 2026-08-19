FROM node:26-trixie AS dev

WORKDIR /usr/app

# Create volume to stores node_modules folder 
RUN mkdir /usr/app/node_modules
VOLUME /usr/app/node_modules

FROM dev AS prod

COPY --chmod=0666 . .

RUN npm install

CMD [ "npm", "run", "dev" ]