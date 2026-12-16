FROM 10.60.40.30/base-images/python:3.12.16-slim-bookworm

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=8080

WORKDIR /app
COPY app.py ./app.py

RUN useradd --system --uid 10001 --no-create-home appuser
USER 10001:10001

EXPOSE 8080
CMD ["python", "app.py"]
