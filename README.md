# Sensorberg MQTT Task

This is my Ansible solution for deploying Mosquitto on Rocky Linux 8.

What I implemented:
- Mosquitto on Rocky Linux 8
- TLS listener on `8883` with mTLS (client certificate required)
- Local listener on `127.0.0.1:1883` for internal exporter access
- Prometheus metrics exporter on `9234`
- Local Docker test setup to run everything end to end

## To Start
From this folder, just run th command


./kickstart.sh

This command:
- starts the Rocky container
- applies the Ansible playbook
- checks broker and exporter status
- runs an mTLS publish test
- checks the metrics endpoint

## To Stop
cd docker && docker-compose down

