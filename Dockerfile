# Stage 1: Build stage
FROM alpine:3.21 AS builder

WORKDIR /app

COPY app/ .

# Stage 2: Production stage
FROM nginx:alpine

RUN apk upgrade --no-cache

COPY --from=builder /app/ /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
