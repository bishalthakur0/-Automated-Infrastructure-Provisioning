#!/bin/bash

# Create S3 bucket for Terraform state
aws s3api create-bucket \
    --bucket my-unique-terraform-state-bucket-12345 \
    --region us-east-1

# Enable versioning on the S3 bucket
aws s3api put-bucket-versioning \
    --bucket my-unique-terraform-state-bucket-12345 \
    --versioning-configuration Status=Enabled

# Create DynamoDB table for Terraform state locking
aws dynamodb create-table \
    --table-name terraform-lock-table \
    --attribute-definitions AttributeName=LockID,AttributeType=S \
    --key-schema AttributeName=LockID,KeyType=HASH \
    --provisioned-throughput ReadCapacityUnits=5,WriteCapacityUnits=5 \
    --region us-east-1

echo "S3 bucket and DynamoDB table created successfully."