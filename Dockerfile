FROM golang:alpine AS builder
ARG GCSFUSE_VERSION=1.4.2
ENV GO111MODULE=off
ENV GOPATH /go

RUN apk --update --no-cache add git fuse fuse-dev;
RUN go get -d github.com/googlecloudplatform/gcsfuse
RUN go install github.com/googlecloudplatform/gcsfuse/tools/build_gcsfuse
RUN build_gcsfuse ${GOPATH}/src/github.com/googlecloudplatform/gcsfuse /tmp ${GCSFUSE_VERSION}

FROM alpine
ENV MOUNT_POINT=/bucket

RUN mkdir -p ${MOUNT_POINT}
RUN apk --update --no-cache add bash vim

COPY --from=builder /tmp/bin/gcsfuse /usr/bin
COPY --from=builder /tmp/sbin/mount.gcsfuse /usr/sbin
COPY entrypoint /usr/sbin/entrypoint
RUN ln -s /usr/sbin/mount.gcsfuse /usr/sbin/mount.fuse.gcsfuse \
    && chmod +x /usr/sbin/entrypoint

ENTRYPOINT [ "/usr/sbin/entrypoint" ]
CMD [ "/bin/bash" ]
WORKDIR /

