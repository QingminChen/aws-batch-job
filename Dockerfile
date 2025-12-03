# FROM python:3.13.5-slim
# It pulls image from ooficial docker hub directly
FROM 017820672559.dkr.ecr.us-east-1.amazonaws.com/python:3.13.5-slim
WORKDIR /app
COPY ./requirements.txt /app/requirements.txt
RUN pip install -r requirements.txt
COPY . /app
CMD [ "python", "app.py" ]