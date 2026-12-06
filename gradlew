#!/bin/sh
set -eu

DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
GRADLE_HOME="${GRADLE_USER_HOME:-$HOME/.gradle}"
DIST_DIR="$GRADLE_HOME/wrapper/dists/gradle-8.5-bin"
WRAPPER_JAR="$DIST_DIR/wrapper.jar"

mkdir -p "$DIST_DIR"

if [ -f "$DIR/gradle/wrapper/gradle-wrapper.properties" ]; then
  cp "$DIR/gradle/wrapper/gradle-wrapper.properties" "$DIST_DIR/wrapper.properties"
fi

if [ ! -f "$WRAPPER_JAR" ]; then
  curl -fsSL -o "$WRAPPER_JAR" \
    "https://raw.githubusercontent.com/gradle/gradle/v8.5.0/gradle/wrapper/gradle-wrapper.jar"
fi

exec java -Xmx2048m -classpath "$WRAPPER_JAR" org.gradle.wrapper.GradleWrapperMain "$@"
