FROM python:3.12.9-slim

COPY api_folder api_folder
COPY models models
COPY requirements.txt requirements.txt

RUN pip install -r requirements.txt

CMD uvicorn api_folder.api:app --host 0.0.0.0 --port $PORT
