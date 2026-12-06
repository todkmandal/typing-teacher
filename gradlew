#!/bin/sh
set -eu

DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
GRADLE_HOME="${GRADLE_USER_HOME:-$HOME/.gradle}"
WRAPPER_JAR="$GRADLE_HOME/wrapper/dists/gradle-8.5-bin/wrapper.jar"

mkdir -p "$(dirname "$WRAPPER_JAR")"

if [ ! -f "$WRAPPER_JAR" ]; then
  curl -fsSL -o "$WRAPPER_JAR" \
    "https://raw.githubusercontent.com/gradle/gradle/v8.5.0/gradle/wrapper/gradle-wrapper.jar"
fi

exec java -Xmx2048m -classpath "$WRAPPER_JAR" org.gradle.wrapper.GradleWrapperMain "$@"
