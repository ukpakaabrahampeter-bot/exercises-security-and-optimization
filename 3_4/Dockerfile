FROM docker:29.10.2-cli-alpine3.25

WORKDIR /app

RUN apk add --no-cache bash git

COPY builder.sh .

ENTRYPOINT ["./builder.sh"]

