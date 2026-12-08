#!/bin/bash
cd /opt/minecraft/
umask 002
echo "Downloading Minecraft Server 26.4..."
wget https://piston-data.mojang.com/v1/objects/61082a6d523bb729ae1e775a0c3c74bdee576c27/server.jar
echo "Starting Minecraft Server..."
java -Xmx1024M -Xms1024M -jar server.jar nogui
echo "Accepting the EULA..."
echo "eula=true" > eula.txt
echo "Creating FIFO for server management..."
mkfifo serverinput
echo "Disabling server whitelist..."
sed -ire "s/^white-list=true$/white-list=false/" server.properties