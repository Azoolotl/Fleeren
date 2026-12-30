#!/bin/sh
set -eu

APP_HOME=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
WRAPPER_JAR="$APP_HOME/gradle/wrapper/gradle-wrapper.jar"

# The wrapper binary is stored as base64 because repository text-file writes
# cannot preserve arbitrary binary bytes. Recreate it on first run.
if [ ! -f "$WRAPPER_JAR" ]; then
    base64 --decode "$WRAPPER_JAR.b64" > "$WRAPPER_JAR"
fi

if [ -n "${JAVA_HOME:-}" ]; then
    JAVACMD="$JAVA_HOME/bin/java"
else
    JAVACMD=java
fi

exec "$JAVACMD" -Xmx64m -Xms64m -Dorg.gradle.appname=gradlew -jar "$WRAPPER_JAR" "$@"
