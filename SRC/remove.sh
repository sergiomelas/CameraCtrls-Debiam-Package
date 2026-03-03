#!/bin/bash
#This script will install Kernel pach for current kernel

########################################################################################

echo  " "
echo  " ##################################################################"
echo  " #            removes Cameractrls from GITHUB                     #"
echo  " #             Thx to mkubecek for his amazing work               #"
echo  " #          at https://github.com/soyersoyer/cameractrls.git      #"
echo  " #                Email: sergiomelas@gmail.com                    #"
echo  " #                   Released under GPV V3.0                      #"
echo  " #                                                                #"
echo  " ##################################################################"
echo  " "

echo  ""

VAR=$0
DIR="$(dirname "${VAR}")"
cd  "${DIR}"

echo  "*************************************************************************************************************"
echo  "Login as administrator to install"
sudo ls >/dev/null
echo  ""
sudo rm -fR ~/bin/cameractrls
sudo rm /usr/share/applications/cameractrls.desktop

