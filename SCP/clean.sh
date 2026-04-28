#!/bin/bash

### Universal
    rm -rf /usr/share/man/*
    rm -rf /var/cache/apk/*
    rm -rf /tmp/*

### Specific
    apk del $FETCH_DEPS
    apk del $PYTHON_BUILD_PACKAGES
    rm -rf /usr/src/python 
