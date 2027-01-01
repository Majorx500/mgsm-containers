#!/bin/bash



# $1 -- gameversion $2 -- gamedir
base_dir=./
JAVA_ARGS="java"
if [[ -v MEMORY_SIZE ]]; then

  JAVA_ARGS="$JAVA_ARGS -Xms$MEMORY_SIZE -Xmx$MEMORY_SIZE"
fi

if [[ ! -f $base_dir/fabricmc.jar ]]; then

  wget "https://meta.fabricmc.net/v2/versions/loader/$GAME_VERSION/0.20.1/1.1.2/server/jar" -O "./fabricmc.jar" 1>/dev/null
  chmod +x "./fabricmc.jar"

  echo "eula=true" >./eula.txt
  echo "Installing server"

  echo "stop" | "$JAVA_ARGS" -jar fabricmc.jar -nogui
fi

if [[ ! $(id -u) -eq $PUID ]]; then
  if [[ $(id -u) -eq 0 ]]; then
    groupmod -o -g "$PGID" mgsm
    usermod  -o -u "$PUID" mgsm
    chown -vR "$PUID:$PGID" /data
  fi
  JAVA_ARGS="gosu mgsm:mgsm $JAVA_ARGS"
fi

exec $JAVA_ARGS -jar fabricmc.jar -nogui
