FROM python:3.11 AS builder

WORKDIR /app

RUN pip install requests

FROM python:3.11 AS runtime

WORKDIR /app
COPY --from=builder /usr/local/bin /usr/local/bin

CMD ["python", "--version"]

