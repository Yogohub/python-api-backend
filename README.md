# python-api-backend

Small Python HTTP API for trying the TKI Office Cloud image build flow. Its base image comes from the internal Harbor mirror `10.60.40.30/base-images/python:3.12.16-slim-bookworm`; the app uses only the Python standard library, so the build needs no package download.

## Endpoints

- `GET /` returns a short JSON greeting.
- `GET /health` returns `{"status":"ok"}`.
- Other paths return JSON `404`.

The server listens on port `8080` by default. Set `PORT` to override it. The container runs as non-root UID `10001`.

## Build and run locally

```sh
docker build -t python-api-backend:local .
docker run --rm -d --name python-api-backend-test -p 8080:8080 python-api-backend:local
curl --fail http://127.0.0.1:8080/health
docker stop python-api-backend-test
```

The Jenkins build registration is intentionally not created yet. After registration in `infra-office`, Jenkins can build this repository's root `Dockerfile` and push the image to Harbor.
