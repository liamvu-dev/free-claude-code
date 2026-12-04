FROM python:3.14.10-slim

WORKDIR /app
RUN pip install --no-cache-dir uv==0.13.7 \
    && useradd --create-home --uid 1000 fcc \
    && install -d -o fcc -g fcc /home/fcc/.fcc

COPY pyproject.toml uv.lock README.md LICENSE ./
COPY scripts/update scripts/update
COPY src src

ARG FCC_VERSION=0.0.0+docker
RUN SETUPTOOLS_SCM_PRETEND_VERSION="$FCC_VERSION" uv sync --locked --no-dev --no-editable

COPY scripts/docker_entrypoint.py ./

ENV PATH="/app/.venv/bin:$PATH" \
    FCC_OPEN_BROWSER=false
USER fcc
EXPOSE 8082
ENTRYPOINT ["python", "/app/docker_entrypoint.py"]
CMD ["fcc-server"]
