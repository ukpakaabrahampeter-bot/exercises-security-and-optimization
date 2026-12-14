#!/bin/bash

GITHUB_REPO=$1
DOCKER_IMAGE=$2

set -e

if [[ "$#" -ne 2 ]]; then
	echo "Usage: ./builder.sh <github-repo> <docker-image>"
	exit 1
fi

repo_pattern='^[^/]+/[^/]+$'

if [[ ! "$GITHUB_REPO" =~ $repo_pattern ]] || [[ ! "$DOCKER_IMAGE" =~ $repo_pattern ]]; then
    echo "Error: Arguments must be in 'username/repository' format (e.g., mluukkai/express_app)"
    exit 1
fi

git clone https://github.com/"$GITHUB_REPO"
repo_name=$(basename "$1")

docker build -t "$DOCKER_IMAGE" "./$repo_name"

if [[ -n "$DOCKER_USER" && -n "$DOCKER_PWD" ]]; then
    echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin
fi

docker push "$DOCKER_IMAGE"


