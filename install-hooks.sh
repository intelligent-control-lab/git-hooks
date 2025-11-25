#!/bin/bash
# Run this from the git-hooks submodule directory
cp ./* ../.git/hooks/
chmod +x ../.git/hooks/*
echo "Local git hooks installed."