# syntax=docker/dockerfile:1

FROM hts2-rg-jenkins-rt-docker.jfrog.io/library/node:22-alpine
WORKDIR /app
COPY . .
RUN npm install --production
CMD ["node", "src/index.js"]
EXPOSE 3000
