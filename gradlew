#!/usr/bin/env sh

#
# Copyright 2015 the original author or authors.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Add default JVM options here. You can also use JAVA_OPTS and GRADLE_OPTS to pass any JVM options to Gradle.
DEFAULT_JVM_OPTS=""

APP_NAME="Gradle"
APP_BASE_NAME=`basename "$0"`

# Use the maximum available, or set MAX_FD != -1 to use that value.
MAX_FD="maximum"

warn () {
    echo "$*"
}

die () {
    echo
    echo "$*"
    echo
    exit 1
}

# OS specific support (must be 'true' or 'false').
cygwin=false
msys=false
darwin=false
nonstop=false
case "`uname`" in
  CYGWIN* )
    cygwin=true
    ;;
  Darwin* )
    darwin=true
    ;;
  MINGW* )
    msys=true
    ;;
  NONSTOP* )
    nonstop=true
    ;;
esac

# For Cygwin, ensure paths are in UNIX format before anything is touched.
if ${cygwin} ; then
    [ -n "$JAVA_HOME" ] && JAVA_HOME=`cygpath --unix "$JAVA_HOME"`
fi

# Attempt to set APP_HOME
# Resolve links: $0 may be a link
PRG="$0"
# Need this for relative symlinks.
while [ -h "$PRG" ] ; do
    ls=`ls -ld "$PRG"`
    link=`expr "$ls" : '.*-> \(.*\)$'`
    if expr "$link" : '/.*' > /dev/null; then
        PRG="$link"
    else
        PRG=`dirname "$PRG"`"/$link"
    fi
done
SAVED="`pwd`"
cd "`dirname \"$PRG\"`/" >/dev/null
APP_HOME="`pwd -P`"
cd "$SAVED" >/dev/null

# Attempt to set JAVA_HOME if it's not already set.
if [ -z "$JAVA_HOME" ]; then
    if ${darwin}; then
        [ -x '/usr/libexec/java_home' ] && export JAVA_HOME=`/usr/libexec/java_home`
    fi
fi
if [ -z "$JAVA_HOME" ]; then
    # If java is in path, use it.
    if [ -x "$(command -v java)" ]; then
        # Set JAVA_HOME to parent of java executable.
        # Should work for both Oracle and OpenJDK.
        # This is needed for some cases where Gradle needs to launch a separate Java process
        # e.g. to determine the Java version.
        JAVA_EXE="$(command -v java)"
        JAVA_HOME="$(dirname "$JAVA_EXE")"
        if [ "bin" = "$(basename "$JAVA_HOME")" ]; then
            JAVA_HOME="$(dirname "$JAVA_HOME")"
        fi
    fi
fi
if [ -z "$JAVA_HOME" ]; then
    die "ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.

Please set the JAVA_HOME variable in your environment to match the
location of your Java installation."
fi

# Add on extra jar files to CLASSPATH
CLASSPATH="$APP_HOME/gradle/wrapper/gradle-wrapper.jar"

# Determine the Java command to use to start the JVM.
if [ -n "$JAVA_HOME" ] ; then
    if [ -x "$JAVA_HOME/jre/sh/java" ] ; then
        # IBM's JDK on AIX uses strange locations for the executables
        JAVACMD="$JAVA_HOME/jre/sh/java"
    else
        JAVACMD="$JAVA_HOME/bin/java"
    fi
    if [ ! -x "$JAVACMD" ] ; then
        die "ERROR: JAVA_HOME is set to an invalid directory: $JAVA_HOME

Please set the JAVA_HOME variable in your environment to match the
location of your Java installation."
    fi
else
    JAVACMD="java"
    which java >/dev/null 2>&1 || die "ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.

Please set the JAVA_HOME variable in your environment to match the
location of your Java installation."
fi

# Increase the maximum file descriptors if we can.
if ! ${cygwin} && ! ${darwin} && ! ${nonstop} ; then
    MAX_FD_LIMIT=`ulimit -H -n`
    if [ $? -eq 0 ] ; then
        if [ "$MAX_FD" = "maximum" -o "$MAX_FD" = "max" ] ; then
            # Use the system limit
            MAX_FD="$MAX_FD_LIMIT"
        fi
        ulimit -n $MAX_FD
        if [ $? -ne 0 ] ; then
            warn "Could not set maximum file descriptor limit: $MAX_FD"
        fi
    else
        warn "Could not query maximum file descriptor limit: $MAX_FD_LIMIT"
    fi
fi

# For Cygwin, switch paths to Windows format before running java
if ${cygwin} ; then
    APP_HOME=`cygpath --path --windows "$APP_HOME"`
    CLASSPATH=`cygpath --path --windows "$CLASSPATH"`
    JAVA_HOME=`cygpath --path --windows "$JAVA_HOME"`
fi

# Split up the JVM options passed in via JAVA_OPTS and GRADLE_OPTS.
# Set GRADLE_OPTS and JAVA_OPTS to nothing to avoid passing them to the new process.
# We need to do this to avoid passing the same options multiple times to the JVM.
# In particular, this avoids passing the same debug options multiple times to the JVM,
# which would cause the JVM to fail to start.
# We also need to be careful to not quote the options, as that would cause the options to be
# passed as a single argument to the JVM.
# (see https://issues.gradle.org/browse/GRADLE-3225)
JVM_OPTS_ARRAY=()
for OPTS in "${JAVA_OPTS}" "${GRADLE_OPTS}"; do
    # Based on https://stackoverflow.com/a/25580732
    # The magic numbers are the ASCII codes for ' (single quote), " (double quote) and \ (backslash).
    # The sed command replaces all unescaped quotes with a null character.
    # The tr command splits the string by null characters.
    # The grep command filters out empty strings.
    # The xargs command trims leading and trailing whitespace.
    # The read command reads the options into an array.
    read -r -a OPTS_ARRAY <<< "$(echo "${OPTS}" | sed -e 's@\\"\([^"]*\)"@\1@g' -e "s@'[^']*'@@g" -e 's@"[^"]*"@@g' -e 's/\\ / /g' | tr ' ' '\n' | grep . | xargs)"
    JVM_OPTS_ARRAY+=("${OPTS_ARRAY[@]}")
done
JAVA_OPTS=
GRADLE_OPTS=

# Execute Gradle
exec "$JAVACMD" \
    "${JVM_OPTS_ARRAY[@]}" \
    -Dorg.gradle.appname="$APP_BASE_NAME" \
    -classpath "$CLASSPATH" \
    org.gradle.wrapper.GradleWrapperMain \
    "$@"
