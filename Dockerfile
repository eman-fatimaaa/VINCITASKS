
# Stage 1 : Installation des dépendances
FROM python:3.15-slim AS build

WORKDIR /build

COPY requirements.txt .

RUN pip install --no-cache-dir --prefix=/install -r requirements.txt


# Stage 2 : Image finale
FROM python:3.15-slim

RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY --from=build /install /usr/local

ARG APP_VERSION=dev

ENV APP_VERSION=${APP_VERSION}
ENV VINCITASKS_DB=/tmp/vincitasks.db
ENV PYTHONUNBUFFERED=1

RUN useradd --uid 10001 --create-home appuser

COPY --chown=10001:10001 app/ ./app/
COPY --chown=10001:10001 wsgi.py .

USER 10001

EXPOSE 8000

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8000/health', timeout=3)" || exit 1

CMD ["gunicorn", "-b", "0.0.0.0:8000", "wsgi:app"]
