FROM debian:bookworm

# 1) System deps
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        ca-certificates curl bash && \
    rm -rf /var/lib/apt/lists/*

# 2) Create app directory
WORKDIR /app

# 3) Copy your app (adjust to your project)
COPY . .

# 4) Expose the port your app will listen on (match Railway PORT)
EXPOSE 8080

# 5) Start command – MUST be long-running
CMD ["bash", "-c", "python3 main.py"]  # or npm start / gunicorn / your server
