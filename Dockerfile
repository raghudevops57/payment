FROM          python:3
RUN           mkdir /app
RUN           useradd -d /app -u 2000 roboshop
RUN           chown roboshop:roboshop -R /app
#USER          roboshop
WORKDIR       /app
COPY          payment-docker.ini payment.ini
COPY          payment.py .
COPY          rabbitmq.py .
COPY          requirements.txt .
RUN           pip3 install -r requirements.txt
CMD           ["/usr/local/bin/uwsgi", "--ini", "payment.ini"]
