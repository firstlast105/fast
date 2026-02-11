# Dockerfile for a Python Stock Marketing AI Agent with Warp Support

# Use the official Python image from the Docker Hub
FROM python:3.9-slim

# Set the working directory in the container
WORKDIR /app

# Copy requirements.txt first to leverage Docker cache
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY . .

# Build the Warp terminal user interface
RUN curl -sSL https://raw.githubusercontent.com/warp/warp/main/install.sh | sh

# Run the application
CMD ["warp", "python", "main.py"]