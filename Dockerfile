FROM python:3.13-slim

# Compiler + libpq headers, because requirements.txt builds psycopg2 from source
RUN apt-get update \
    && apt-get install -y --no-install-recommends gcc libc6-dev libpq-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
# tzdata gives zoneinfo the America/Chicago rules inside the slim image
RUN pip install --no-cache-dir -r requirements.txt tzdata
COPY *.py ./

RUN useradd --create-home bot
USER bot
ENV PYTHONUNBUFFERED=1
CMD ["python", "check_road_grip.py"]
