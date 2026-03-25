#!/bin/bash

BUCKET="devops-al03081455-version2-2026"

echo "Actualizando repo..."
git pull origin main

echo "Subiendo a S3..."
aws s3 sync . s3://$BUCKET --delete --exclude ".git/*"

echo "Listo 🚀"
echo "URL:"
echo "http://$BUCKET.s3-website-us-east-1.amazonaws.com"
