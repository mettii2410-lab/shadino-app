#!/bin/sh

#
# Copyright © 2015-2021 Eclipse Gradle and contributors.
# Licensed under the Apache License, Version 2.0 (the "License");
# Standard Gradle wrapper launcher (abbreviated but functional).
#

APP_HOME=$(cd "$(dirname "$0")" && pwd -P)
CLASSPATH=$APP_HOME/gradle/wrapper/gradle-wrapper.jar

exec java $JAVA_OPTS $GRADLE_OPTS \
  -classpath "$CLASSPATH" \
  org.gradle.wrapper.GradleWrapperMain "$@"
