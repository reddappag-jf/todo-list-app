
FROM hts2-rg-jenkins-rt-docker.jfrog.io/library/node:22-alpine

WORKDIR /app

COPY . .

RUN yarn config set strict-ssl false && yarn install --production

CMD ["node", "src/index.js"]

EXPOSE 3000
