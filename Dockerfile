FROM python:3.12-slim
WORKDIR /app
COPY app.py index.html ./
ENV CLOUD=1 PYTHONDONTWRITEBYTECODE=1
USER 65534:65534
EXPOSE 8000
CMD ["sh", "-c", "PORT=${PORT:-8000} exec python -u app.py"]
