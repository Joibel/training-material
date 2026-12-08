#!/bin/bash
date +%s > /root/setup-start
curl -s https://raw.githubusercontent.com/argoproj-labs/training-material/lighter-killercoda/argo-workflows/install.sh | MINIO=1 sh
echo "Setup took $(( $(date +%s) - $(cat /root/setup-start) ))s"
