FROM python:3

RUN pip install exabgp
RUN mkdir -p /etc/exabgp && exabgp --fi > /usr/local/etc/exabgp/exabgp.env
RUN mkfifo /run/exabgp.in && \
    mkfifo /run/exabgp.out && \
    chmod 666 /run/exabgp.in && \
    chmod 666 /run/exabgp.out

RUN apt update && apt install net-tools nano
COPY exabgp.env /usr/local/etc/exabgp/

ENTRYPOINT ["exabgp"]
CMD ["--help"]