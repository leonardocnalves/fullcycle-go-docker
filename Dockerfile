# Etapa de build
FROM golang:1.24.2-alpine AS builder
WORKDIR /app
COPY . .
RUN go build -ldflags="-s -w" -o fullcycle

# Etapa final (imagem mínima)
FROM scratch
COPY --from=builder /app/fullcycle /fullcycle
CMD ["/fullcycle"]