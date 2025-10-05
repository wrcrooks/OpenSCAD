FROM alpine:latest

EXPOSE 8000

ENV NODE=LOCAL-BUILD

RUN apk add --update nodejs npm git

RUN cd / && git clone https://github.com/seasick/openscad-web-gui && cd openscad-web-gui && npm i

WORKDIR /openscad-web-gui

RUN adduser -u 5678 --disabled-password --gecos "" appuser && chown -R appuser /openscad-web-gui
USER appuser

CMD ["npm", "run", "dev"]
