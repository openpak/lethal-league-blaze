# syntax=docker/dockerfile:1
# Lethal League Blaze front (lethal-league-blazed): /healthz + /readyz over the
# title's NEX listeners. Plain HTTP on 23172 (requested port base 23170 + 2).
FROM --platform=$BUILDPLATFORM golang:1.26-alpine@sha256:d8fb4fff81351d1107e8cf6e1e542e556dcb78bb55e70631c65813e4a4e685dd AS build
ARG TARGETOS TARGETARCH
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH GOWORK=off go build -trimpath -buildvcs=false -ldflags="-s -w" -o /out/lethal-league-blazed ./cmd/lethal-league-blazed

FROM gcr.io/distroless/static@sha256:4c2cd1dee442c9a99924a378c7c126fac8fef14771579ef567c3f2bdd7a5122a
COPY --from=build /out/lethal-league-blazed /lethal-league-blazed
USER nonroot:nonroot
EXPOSE 23172
ENTRYPOINT ["/lethal-league-blazed"]
