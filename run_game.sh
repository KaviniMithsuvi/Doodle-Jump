#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p build
javac -d build src/*.java
exec java -cp build DoodleJumpGame
