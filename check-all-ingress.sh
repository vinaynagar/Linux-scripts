#!/bin/bash
kubectl get ing -A --no-headers | awk '{print $4}' > host.txt
while IFS= read -r line; do
echo "" && echo $line | tee -a host_status.txt
curl --connect-timeout 10 --max-time 30   --no-keepalive --write-out "%{http_code},%{time_total}\n" --silent --output /dev/null https://$line | tee -a host_status.txt
done < host.txt
