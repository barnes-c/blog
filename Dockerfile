ARG BUILDPLATFORM

# The output is static HTML, so build natively and only copy into the target arch.
FROM --platform=$BUILDPLATFORM ghcr.io/gohugoio/hugo:v0.172.3@sha256:9a16babd604d23ada7858b9171a4d7d9c5c74c468c71548ba84ef6f4a8b7c050 AS build
USER root
WORKDIR /project
COPY . .
RUN hugo --minify --gc --panicOnWarning

FROM ghcr.io/nginx/nginx-unprivileged:1.31.11-alpine@sha256:49e1d0154e09907c0042c8ac6c48b760c3f1a36d0859bbe29be7738134d794b8

ARG BUILD_TIMESTAMP="n/a"
ARG COMMIT_HASH="n/a"
ARG IMAGE_NAME="blog"
ARG IMAGE_URL_BASE="github.com/barnes-c"
ARG VERSION="dev"

LABEL \
    org.opencontainers.image.authors="https://${IMAGE_URL_BASE}" \
    org.opencontainers.image.created="${BUILD_TIMESTAMP}" \
    org.opencontainers.image.description="Blog for https://blog.barnes.biz" \
    org.opencontainers.image.documentation="https://blog.barnes.biz" \
    org.opencontainers.image.ref.name="${VERSION}" \
    org.opencontainers.image.revision="${COMMIT_HASH}" \
    org.opencontainers.image.source="https://${IMAGE_URL_BASE}/${IMAGE_NAME}.git" \
    org.opencontainers.image.title="${IMAGE_NAME}" \
    org.opencontainers.image.url="https://${IMAGE_URL_BASE}/${IMAGE_NAME}" \
    org.opencontainers.image.vendor="Barnes-C" \
    org.opencontainers.image.version="${VERSION}"

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /project/public /usr/share/nginx/html

EXPOSE 8080
