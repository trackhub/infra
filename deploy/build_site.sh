#!/bin/bash

set -e

TAG=$(date +%F)_$(date +%s)
BUILD_PATH=builds/site_$TAG
REGISTRY="${REGISTRY:-localhost:5000}"
IMAGE_NAME="${REGISTRY}/trackhub-web:${TAG}"
IMAGE_NAME_LATEST="${REGISTRY}/trackhub-web-prod:latest"
NAMESPACE="trackhub"

echo "Build path $BUILD_PATH"

BUILD_BRANCH=master

git clone -b "$BUILD_BRANCH" git@github.com:trackhub/website.git "$BUILD_PATH"

echo "Building base image trackhub-web"
podman build --tag=trackhub-web "$BUILD_PATH/docker/web/"

echo "Building container image $IMAGE_NAME"
podman build -t "$IMAGE_NAME" -f "$BUILD_PATH/docker/web/prod/Dockerfile_v2" "$BUILD_PATH"
podman tag "$IMAGE_NAME" "$IMAGE_NAME_LATEST"

echo "Pushing image to registry $REGISTRY"
podman push --tls-verify=false "$IMAGE_NAME"
podman push --tls-verify=false "$IMAGE_NAME_LATEST"

echo "Applying k3s manifests"
kubectl -n "$NAMESPACE" apply -k "k8s/"

echo "Updating deployment image to $IMAGE_NAME"
kubectl -n "$NAMESPACE" set image deployment/trackhub-web trackhub-web="$IMAGE_NAME"
kubectl -n "$NAMESPACE" rollout status deployment/trackhub-web

echo "Deployment complete: $IMAGE_NAME"
