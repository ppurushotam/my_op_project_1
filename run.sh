#!/bin/bash
set -e

NARGS=$#
if [ $NARGS -gt 0 ] 
then 
  exec $@
else
    $TOMCAT_HOME/bin/startup.sh
    tail -f /dev/null
fi