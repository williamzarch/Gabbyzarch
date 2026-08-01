FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
# Ensure that the SQLite database and the working directory are fully writable by any running user (resolves non-root 502 startup crashes!)
RUN chmod -R 777 /app && chmod 666 /app/agentforge.db || true
EXPOSE 8000
CMD ["python", "app.py"]
