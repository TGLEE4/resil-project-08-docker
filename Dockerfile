# Dockerfile is a text file containing instructions Docker uses to build a Docker image
FROM python:3.12-slim

WORKDIR /app

COPY app.py .

EXPOSE 8080

CMD ["python", "app.py"]
