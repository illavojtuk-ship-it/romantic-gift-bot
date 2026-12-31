
FROM python:3.12-slim
WORKDIR /app
COPY romantic_gift_bot.zip /tmp/bot.zip
RUN python -c "import zipfile; zipfile.ZipFile('/tmp/bot.zip').extractall('/app')"
RUN pip install --no-cache-dir -r requirements.txt
ENV PORT=8000
CMD ["python", "app.py"]
