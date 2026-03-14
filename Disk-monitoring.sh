#!/bin/bash

#----------------------DISK STATUS-------------------------------
DISK_PER_LIMIT="75";
EMAIL_LIST="myid@gmail.com";

#set -x
echo ====================== $(date) ==============
for HOST in `cat hostlist.txt`
do
echo "$HOST";
ssh $HOST  df -H | grep -vE '^Filesystem|tmpfs|cdrom' | awk '{ print $5 " " $6 }' | while read output;
do
  echo $output
  usep=$(echo $output | awk '{ print $1}' | cut -d'%' -f1  )
  partition=$(echo $output | awk '{ print $2 }' )

#echo  ========== $userp ===========
#echo  ========== $partition ===========
  if [ $usep -ge $DISK_PER_LIMIT ]; then
  echo "Running out of space \"$partition ($usep%)\"  on Host  $(hostname) as  on  $(date)" |mailx -s " Alert : Server $(hostname) is Almost out of disk space $usep%" $EMAIL_LIST
 exit;
  fi
done

done

echo ====================== $(date) ==============
