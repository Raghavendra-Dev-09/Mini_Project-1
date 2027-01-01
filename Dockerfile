FROM python:3.12-slim as firstb
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .

FROM firstb as finalb
RUN pip install -r requirements.txt
COPY ..
CMD ["flask", "--app", "app", "run", "--host=0.0.0.0", "--port=5000"]
