# ====================================================================
# PROJECT SETUP SCRIPT: System Patching, Users & Permission Boundaries
# ====================================================================

echo "=== 1. Starting System Updates ==="
sudo apt update && sudo apt upgrade -y

echo "=== 2. Creating Environment Directories ==="
cd /tmp
mkdir -p webapp
cd webapp

echo "=== 3. Logging Environment Initialization ==="
echo "Project initialized on $(date)" > project.log
echo "Developer assignment: hammad" >> project.log

echo "=== 4. Provisioning Team Accounts ==="
# Explicitly creating the group
sudo groupadd devteam

# Explicitly creating the user hammad
sudo adduser --disabled-password --gecos "" hammad

# Explicitly adding hammad to the devteam group
sudo usermod -aG devteam hammad

echo "=== 5. Applying Security Permissions Math (755) ==="
sudo chown hammad /tmp/webapp
sudo chgrp devteam /tmp/webapp
sudo chmod 755 /tmp/webapp

echo "=== Automation Complete Successfully ==="
