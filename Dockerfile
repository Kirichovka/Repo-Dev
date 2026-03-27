FROM python:3.10.0-alpine
COPY requirements.txt /code/requirements.txt
COPY main.py /code/main.py
WORKDIR /code
RUN pip install --no-cache-dir --upgrade -r requirements.txt
EXPOSE 8000
CMD ["uvicorn", "main:app", "--host", "--reload"]