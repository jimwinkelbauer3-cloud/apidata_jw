#!/bin/bash
# fastapi_jw.sh
# cd /home/jim/Documents/Python_Stuff/ArjanCodes/examples-main/2026/apidata

# chmod 755 fastapi_jw.sh
# chmod +x  
# To Call just type ./demp0.sh chmod_ALL.sh
# To Call just type   source ./fastapi_jw.sh 
## URL: http://tldp.org/LDP/abs/html/index.html
## Advanced Bash-Scripting Guide
#====================================
: << 'COMMENT'

✅ What This Version Does

✔ System-wide scan (/, /opt, /usr/local)

⚠️  Important: “Creation date” on Linux
A standard Bash script runs in a subshell,
and any environment changes (like activating a virtual environment) are lost
when the script finishes.

Sourcing the script (e.g., by running source <script_name>
or . <script_name>) runs the commands in your current shell,
allowing the changes to perscd ~Documents/Linuxist.

Make the script executable:
chmod +x fastapi_jw.sh

*************************
** source ./start_venv.sh
*************************

Run the script by sourcing it in your terminal.
✅ This is C R U C I A L for the virtual environment
to remain active after the script finishes:

COMMENT

# bash clear screen command
clear
echo "Script name: $0 (fastapi_jw.sh)"
date
echo 'fastapi_jw.sh'
echo "
Run the script by sourcing it in your terminal.
✅ This is  C R U C I A L  for the virtual environment
to remain active after the script finishes:"
echo -------------------------------------------
#====================================

# Define the virtual environment directory name
VENV_NAME=".venv"
PROJECT_DIR=/home/jim/Documents/Python_Stuff/ArjanCodes/examples-main


# . Check if directory exists
if [ ! -d "$PROJECT_DIR" ]; then
    echo "Directory \"$PROJECT_DIR\" NOT found. "
else
    echo "Directory \"$PROJECT_DIR\"  exists."
fi

# Change to the project directory
cd "$PROJECT_DIR"
echo "Current Working Directory: "
pwd
echo

if [ -f ".venv/bin/activate" ]; then
    echo "⭐ Virtual environment s/b active. "
    source ".venv/bin/activate"
else
    echo " ⚠️  Error: Unable to find the activation script."
    echo '-f "$VENV_PATH/bin/activate" ... this is crazzy!! ' 
fi

# 5. Pause the script (once sourced, this will pause your main shell)
echo " Press [Enter] to continue (and stay in the venv)..."
read -r -p ""


echo
echo " ⭐ 😉 👉 😧 👍 😫  ⚠️  $0 "
 
cd /home/jim/Documents/Python_Stuff/ArjanCodes/examples-main/2026/apidata
echo "Current Working Directory: "
pwd
echo
echo 'https://dashboard.fastapicloud.com/jimwinkelbauer3-a6ece2ff/apps/apidata/deployments'
sleep 3

echo "starting Fastapi !!!"
fastapi dev main.py

# fastapi deploy 

#echo End of @shell_script.sh ......
echo "End of bash script $0 ..... "
echo
# sleep 5


