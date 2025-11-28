# 1. Use Python 3.12 (Based on Debian Bookworm - solves the "apt-get" error)
FROM python:3.12-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# 2. Install system dependencies required for MySQL/MariaDB
# We need 'default-libmysqlclient-dev' and 'build-essential' (gcc) to compile the python driver
RUN apt-get update && apt-get install -y \
    default-libmysqlclient-dev \
    build-essential \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# 3. Upgrade pip
RUN pip install --upgrade pip

# 4. Install Python dependencies
WORKDIR /code
COPY ./requirements.txt .
RUN pip install -r requirements.txt

# 5. Copy project files
COPY . /code

COPY ./entrypoint.sh /
RUN chmod +x /entrypoint.sh
ENTRYPOINT [ "sh", "/entrypoint.sh" ]