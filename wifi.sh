#!/bin/bash
# ripped off from bacon linuxbbq.com
# Rainbow edition 8)

# Pass config arg direct?
proname=("$@")

ROOT_UID=0
if [ "$UID" -ne "$ROOT_UID" ]
then
  echo -e "\E[31mYou must be root to run this script.\033[0m"
  exit 87
fi

saveprofile()
{  
   echo -e "\E[35mEnter name for profile:\033[0m "
   read proname
   echo 
   echo -e "\E[32mSaved as /etc/network/net.$proname\033[0m"
   cp /etc/network/interfaces /etc/network/net.$proname
}

loadprofile()
{  
   #echo "killing wlan0, for some reason or other"
   #ifdown wlan0 > /dev/null 2>&1 && ifdown wlan0 > /dev/null 2>&1
   clear 
   ls -1 /etc/network/net.* | cut -d . -f2
   echo -e "\E[33mEnter net. profile to load:\033[0m "
   read proname
   echo
   cp /etc/network/interfaces /etc/network/interfaces.backup
   echo -e "\E[35mCurrent profile saved as /etc/network/interfaces.backup\033[0m"
   cp /etc/network/net.$proname /etc/network/interfaces
   # The next lines are optional, they automatically restart the active interface.
   # snip ------------------------------------
   iface=$(cat /etc/network/interfaces |grep iface|cut -d" " -f2|sed 's/lo//g')
   echo -e "\E[32m$proname loaded!\033[0m \E[33mRestarting:\033[0m \E[34m$iface\033[0m"
   ifdown $iface > /dev/null 2>&1
   echo -e "\E[33mWorking...\033[0m"
   ifup $iface > /dev/null 2>&1
   ping -c2 google.com > /dev/null
   if [ $? -eq 0 ]
      then
        echo -e "\E[32mAll Done!\033[0m"
   else
    echo -e "\E[31mFailed :(\033[0m"
   fi
# ------------------------------------ snap
}
editprofile()
{  
   vim /etc/network/interfaces
}

if [ -z ${proname+x} ]; then

clear
echo -e "\E[36;40mType a key to choose your option:\033[0m"
#echo -e "\E[34m[r]un CENI to config network\033[0m"
echo -e "\E[32m[s]ave current network profile as ...\033[0m"
echo -e "\E[33m[l]oad profile from list\033[0m"
echo -e "\E[35m[e]dit current interfaces file\033[0m"
echo -e "\E[31m[q]uit\033[0m"

read -n1 -s sel

if [ $sel = 's' ]; then
   saveprofile
elif [ $sel = 'l' ]; then
   loadprofile
elif [ $sel = 'q' ]; then
   exit 0
elif [ $sel = 'e' ]; then
   editprofile
#elif [ $sel = 'r' ]; then
#   ceni
fi

else

 cp /etc/network/interfaces /etc/network/interfaces.backup
   echo -e "\E[35mCurrent profile saved as /etc/network/interfaces.backup\033[0m"
   cp /etc/network/net.$proname /etc/network/interfaces
   # The next lines are optional, they automatically restart the active interface.
   # snip ------------------------------------
   iface=$(cat /etc/network/interfaces |grep iface|cut -d" " -f2|sed 's/lo//g')
   echo -e "\E[32m$proname loaded!\033[0m \E[33mRestarting:\033[0m \E[34m$iface\033[0m"
   ifdown $iface > /dev/null 2>&1
   echo -e "\E[33mWorking...\033[0m"
   ifup $iface > /dev/null 2>&1
   ping -c2 google.com > /dev/null
   if [ $? -eq 0 ]
      then
        echo -e "\E[32mAll Done!\033[0m"
   else
    echo -e "\E[31mFailed :(\033[0m"
   fi
fi
