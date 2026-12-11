#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"
mkdir -p bin

echo "Compiling..."
javac -cp "lib/*" -d bin src/*.java

echo "Starting server..."
exec java -cp "bin:lib/*" Main
