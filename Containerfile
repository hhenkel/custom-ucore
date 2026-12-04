#FROM ghcr.io/ublue-os/ucore:stable
FROM ghcr.io/ublue-os/ucore-minimal:stable

COPY build.sh /tmp/build.sh
RUN mkdir -p /etc/ssh

COPY ./etc/ssh/* /etc/ssh/

RUN chmod +x /tmp/build.sh && \
    /tmp/build.sh && \
    rm -f /tmp/build.sh && \
    dnf5 clean all

RUN bootc container lint
