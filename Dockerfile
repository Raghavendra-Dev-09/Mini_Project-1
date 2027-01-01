FROM python:3.12-slim as firstb
WORKDIR /app
COPY requirements.txt
RUN pip install requirements.txt
COPY . .

FROM firstb as finalb
RUN pip install requirements.txt
COPY . .
CMD ["pip","app.py"]
