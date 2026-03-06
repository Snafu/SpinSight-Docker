# SpinSight Docker Image
This is a docker image and docker compose setup with caddy for HTTPS for https://github.com/bretglun/SpinSight

To prevent building the phantom after each up, a volume for `/usr/local/lib/python3.12/site-packages/spinsight` is configured in the `compose.yml` file.

## Create certificates
Run the script `create-certificate.sh` to generate a self-signed certificate for `spinsight.lan`.

Modify the script and the `compose.yml` file if you want to change the domain.

## Build image
To build the image run `docker compose build`

## Run image
To run the image with docker compose, run `docker compose up -d`

The entrypoint script makes an inital call to the SpinSight server in order to trigger phantom data generation.
