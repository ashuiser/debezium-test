
#!/bin/bash

set -e

lstk aws sqs create-queue \
  --queue-name test-queue \
  --region us-east-1

echo "SQS queue created successfully"
