#!/bin/bash
# setup-precommit.sh - automatic pre-commit installation and setup
# Works on Linux, macOS, and Windows Git Bash

set -e

echo "Detecting OS..."
OS="$(uname)"

if [[ "$OS" == "Linux" ]]; then
    echo "Linux detected: checking pre-commit..."
    if ! command -v pre-commit &> /dev/null; then
        echo "pre-commit not found. Installing via apt..."
        sudo apt update
        sudo apt install -y pre-commit
    fi

elif [[ "$OS" == "Darwin" ]]; then
    echo "macOS detected: checking pre-commit..."
    if ! command -v pre-commit &> /dev/null; then
        if ! command -v brew &> /dev/null; then
            echo "Homebrew not found. Please install it: https://brew.sh/"
            exit 1
        fi
        brew install pre-commit
    fi

elif [[ "$OS" == MINGW* || "$OS" == MSYS* ]]; then
    echo "Windows (Git Bash) detected..."
    if command -v python &> /dev/null; then
        PYTHON_CMD="python"
    elif command -v python3 &> /dev/null; then
        PYTHON_CMD="python3"
    else
        echo "❌ Python not found. Please install Python 3 and pip."
        exit 1
    fi

    if ! command -v pre-commit &> /dev/null; then
        echo "pre-commit not found. Installing via pip..."
        $PYTHON_CMD -m pip install --user pre-commit
        export PATH="$HOME/AppData/Roaming/Python/Scripts:$PATH"
    fi
else
    echo "Unsupported OS: $OS"
    exit 1
fi

# Check for pre-commit config file
if [ ! -f ".pre-commit-config.yaml" ]; then
    echo "⚠️ .pre-commit-config.yaml not found in project root."
    exit 1
fi

echo "Cleaning pre-commit cache..."
pre-commit clean

echo "Installing pre-commit hooks..."
pre-commit install

echo "Updating pre-commit hooks..."
pre-commit autoupdate

echo "✅ Pre-commit setup completed successfully."
