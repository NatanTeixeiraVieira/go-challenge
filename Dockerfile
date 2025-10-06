
FROM golang:1.24.7 AS builder
WORKDIR /app
COPY . .
RUN GOOS=linux GOARCH=amd64 go build -ldflags="-s -w" -o fullcycle main.go
RUN apt-get update && \
  apt-get install upx && \
  upx --best fullcycle

FROM scratch
COPY --from=builder /app/fullcycle .
CMD ["/fullcycle"]
