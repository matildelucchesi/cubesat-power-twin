# Backend: the Python core and the FastAPI service.
FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY configs configs
COPY data data
COPY src src

# Run without root. The app writes the TLE cache in data/tle and the trained
# diagnosis model in results/.
RUN useradd --create-home twin && mkdir results && chown -R twin:twin data results
USER twin

EXPOSE 8000
CMD ["uvicorn", "api:app", "--app-dir", "src/cubesat_twin", "--host", "0.0.0.0", "--port", "8000"]
