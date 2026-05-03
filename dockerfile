FROM python:3.14.4-bookworm

RUN apt-get update && \
    apt-get install -y libgdal-dev gcc build-essential make ffmpeg nano && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /djangodockerdemo
COPY requirements.txt /djangodockerdemo/requirements.txt
RUN pip3 install -r /djangodockerdemo/requirements.txt