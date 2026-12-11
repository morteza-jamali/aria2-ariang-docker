#!/bin/bash -eu

# TODO: Fix this line for more security

apt-get update \
    && apt-get install  -y --no-install-recommends openssh-server \
    && rm -rf /var/lib/apt/lists/*
