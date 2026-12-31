FROM python:3.12-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN python -m venv /venv && /venv/bin/pip install --no-cache-dir -r requirements.txt


FROM python:3.12-slim

RUN useradd --create-home --shell /bin/bash notes

WORKDIR /app
COPY --from=builder /venv /venv
COPY app.py .

USER notes
ENV PATH="/venv/bin:$PATH"
ENV PORT=8080
EXPOSE 8080

CMD ["python","app.py"]

