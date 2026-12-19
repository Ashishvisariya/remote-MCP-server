FROM 342547628772.dkr.ecr.us-east-1.amazonaws.com/fastmcp-prd-base-images:mcp-base-python3.13@sha256:b2790079f0ac67d22b62c97a5a548a23af487342e80a172116bc12c1a8875f4c
WORKDIR /app
COPY . /app
ENV PYTHONPATH=/app/src:/app

RUN --mount=type=secret,id=build-env,required=true \
    . /run/secrets/build-env && \
    UV_PROJECT_ENVIRONMENT=/usr/local /opt/fastmcp/bin/uv sync \
      --frozen \
      --no-dev \
      --no-install-project \
      --inexact \
      --python /usr/local/bin/python \
      --no-python-downloads