#!/bin/bash
set -e

echo "Starting docker services..."
cd docker
docker-compose up -d --build
cd ..

echo "Running Ansible playbook..."
ansible-playbook -i ansible/inventory/local.ini ansible/site.yml

echo "Checking mosquitto service..."
docker exec sensorberg_rocky_vm systemctl status mosquitto --no-pager

echo "Checking exporter service..."
docker exec sensorberg_rocky_vm systemctl status mqtt-exporter --no-pager

echo "Testing mTLS publish..."
docker exec sensorberg_rocky_vm mosquitto_pub \
  -h localhost \
  -p 8883 \
  --cafile /etc/mosquitto/certs/ca.crt \
  --cert /etc/mosquitto/certs/client.crt \
  --key /etc/mosquitto/certs/client.key \
  -t "test/topic" \
  -m "smoke-test" \
  -d

echo "Checking metrics endpoint..."
METRICS_OK=0
for i in {1..15}; do
  if curl -s -f http://localhost:9234/metrics | grep -q "mqtt_messages_received_total"; then
    echo "Metrics endpoint is up."
    METRICS_OK=1
    break
  fi
  echo "Waiting for metrics ($i/15)..."
  sleep 2
done

if [ "$METRICS_OK" -ne 1 ]; then
  echo "Metrics endpoint failed to return expected MQTT metrics."
  exit 1
fi

echo "Done."
