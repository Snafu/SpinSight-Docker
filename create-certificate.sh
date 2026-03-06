#!/usr/bin/env sh
openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -days 3650 \
  -noenc -keyout ./certs/selfsigned.key -out ./certs/selfsigned.crt -subj "/CN=spinsight.lan"
