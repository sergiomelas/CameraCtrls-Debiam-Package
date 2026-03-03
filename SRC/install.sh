#!/bin/bash
#This script will install cameracontrol

########################################################################################

echo  " "
echo  " ##################################################################"
echo  " #            Install Cameractrls from GITHUB                     #"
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

rm -fR ~/bin/cameractrls

if [ -d ./cameractrls ]
then
    echo  "*************************************************************************************************************"
    echo "Software directory cameractrls exists. Do you want to update (y/N)?"
    read resp
    if   [ -z $resp  ]
    then
      resp="n"
    fi

    if   [ $resp == 'y' ] || [ $resp == 'Y' ]
    then
      echo  "*************************************************************************************************************"
      echo "Deleting source code"
      yes | rm -r ./cameractrls
      sleep 1
      echo "Attempting to download"
      if ! git clone https://github.com/soyersoyer/cameractrls.git; then
          echo "Failed to download"
          exit 1
      else
           echo  "*************************************************************************************************************"
          echo "Patch succesfully downloaded from github"
      fi
    fi
else
    echo  "*************************************************************************************************************"
    echo "Patch directory cameractrls do not exists . Attempting to download"
    if ! git clone https://github.com/soyersoyer/cameractrls.git; then
        echo  "*************************************************************************************************************"
        echo "Failed to download"
        exit 1
    else
         echo  "*************************************************************************************************************"
        echo "Patch succesfully downloaded from github"
    fi

fi

echo  "*************************************************************************************************************"
echo  "Login as administrator to install"
sudo ls >/dev/null
echo  ""

sudo apt-get install libturbojpeg0:i386 libturbojpeg0
sudo cp -r cameractrls/ /bin/
sudo cp ./payload//cameractrls.desktop /usr/share/applications/
sudo cp ./payload/cameractrls.png /usr/share/icons/

