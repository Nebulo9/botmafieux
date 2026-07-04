FROM python:3.13.14-alpine

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

ENV TOKEN=""
ENV URL=""


ENTRYPOINT ["python", "main.py"]