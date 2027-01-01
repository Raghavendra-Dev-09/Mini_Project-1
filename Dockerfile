FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt
RUN pip install requirements.txt
COPY . .

FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt
RUN pip install requirements.txt
COPY . .
EXPOSE 2000
CMD app.py
