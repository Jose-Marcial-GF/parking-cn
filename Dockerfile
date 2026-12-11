FROM python:3.14-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY src/parking/app.py .

EXPOSE 8080

CMD [ "flask", "--app", "app", "run", "--host=0.0.0.0", "--port=8080"]
