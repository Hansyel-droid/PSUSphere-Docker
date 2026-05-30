# Use official Python slim image
FROM python:3.12-slim

# Prevent .pyc files and enable unbuffered logging
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set working directory inside the container
WORKDIR /app

# Copy and install dependencies first (better layer caching)
COPY requirements.txt /app/
RUN pip install --upgrade pip && pip install --no-cache-dir -r requirements.txt

# Copy the rest of the project
COPY . /app/

# Expose the port Django runs on
EXPOSE 8000

# Run migrations then start the server
CMD ["sh", "-c", "python projectsite/manage.py migrate && python projectsite/manage.py runserver 0.0.0.0:8000"]
