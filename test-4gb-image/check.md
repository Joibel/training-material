## Machine size

`free -h`{{execute}}

`nproc`{{execute}}

## Setup time

`echo "Setup took $(( $(date +%s) - $(cat /root/setup-start) ))s so far"`{{execute}}

The value printed by the setup script, at the end of the install, is the real setup time.

## Pods

Everything should be `Running`, the `minio-job` should be `Completed`, and restart counts should be 0:

`kubectl -n argo get pods`{{execute}}

## Run a workflow that uses artifacts

This checks the workflow controller, the configmap's artifact repository and MinIO together:

`argo submit --watch artifacts-workflow.yaml`{{execute}}

It should end with both steps green and the workflow `Succeeded`.
