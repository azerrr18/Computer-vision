FROM python:3.12-slim

RUN apt-get update && apt-get install -y \
    libglib2.0-0 \
    libgl1 \
    libxcb1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --upgrade pip

RUN pip install --default-timeout=300 aiogram
RUN pip install --default-timeout=300 huggingface-hub
RUN pip install --default-timeout=300 requests
RUN pip install --default-timeout=300 python-dotenv
RUN pip install --default-timeout=300 ultralytics

COPY . .
CMD ["python", "telegram.py"] 
