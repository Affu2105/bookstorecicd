FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    DJANGO_DEBUG=False \
    DJANGO_ALLOWED_HOSTS=localhost,127.0.0.1

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .
RUN python manage.py collectstatic --noinput

EXPOSE 8000

CMD ["sh", "-c", "if [ -z \"$DJANGO_SECRET_KEY\" ]; then echo 'DJANGO_SECRET_KEY must be set at runtime' >&2; exit 1; fi; exec gunicorn bookstore.wsgi:application --bind 0.0.0.0:${PORT:-8000}"]
