FROM golang:alpine AS builder
WORKDIR /src
COPY dispatcher.go .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o dispatcher dispatcher.go

FROM scratch
WORKDIR /app
COPY --from=builder /src/dispatcher .
COPY static ./static
EXPOSE 80
CMD ["./dispatcher"]