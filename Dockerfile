FROM node:22-bookworm

WORKDIR /app/website

EXPOSE 3000 35729
COPY ./docs /app/docs
COPY ./website /app/website
RUN node .yarn/releases/yarn-4.19.0.cjs --version \
    && node .yarn/releases/yarn-4.19.0.cjs install --immutable

CMD ["node", ".yarn/releases/yarn-4.19.0.cjs", "start"]
