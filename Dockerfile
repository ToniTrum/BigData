# Базовый образ
FROM python:3.13-slim

WORKDIR /bigdata

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY lab1 ./lab1

EXPOSE 8888

CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]