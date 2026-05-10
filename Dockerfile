FROM python:3.11-slim
WORKDIR /app
COPY . .
RUN pip install --upgrade pip && pip install -e ".[dev]"
EXPOSE 8504
CMD ["chainlit", "run", "apps/chainlit_app.py", "-w", "--host", "0.0.0.0", "--port", "8504"]
