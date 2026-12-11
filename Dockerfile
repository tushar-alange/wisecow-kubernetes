
FROM ubuntu:22.04

WORKDIR /app

RUN apt-get update && \
    apt-get install -y bash fortune-mod cowsay netcat-openbsd && \
    rm -rf /var/lib/apt/lists/*

ENV PATH="/usr/games:${PATH}"

COPY wisecow.sh .

# Convert Windows CRLF to Linux LF
RUN sed -i 's/\r$//' wisecow.sh

RUN chmod +x wisecow.sh

EXPOSE 4499

CMD ["./wisecow.sh"]
