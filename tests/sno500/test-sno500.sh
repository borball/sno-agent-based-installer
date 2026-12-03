#!/bin/bash

version=${1:-stable-5.0}

cluster=sno500
iso_server=192.168.14.30

basedir="$( cd "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
root_path="$( cd "$(dirname "$0")/../.." >/dev/null 2>&1 ; pwd -P )"
iso_cmd="$root_path"/sno-iso.sh
sno_workspace="$root_path"/instances/"$cluster"
install_cmd="$root_path"/sno-install.sh
config="$basedir"/config-"$cluster".yaml
day2_cmd="$root_path"/sno-day2.sh
ready_cmd="$root_path"/sno-ready.sh

iso(){
    echo "Generate ISO"
    rm -rf $sno_workspace
    $iso_cmd $config $version
    scp $sno_workspace/agent.x86_64.iso $iso_server:/var/www/html/iso/$cluster.iso
}

install(){
  echo "Install OCP cluster $cluster"
  $install_cmd
}

day2(){
  echo "Day2"
  $day2_cmd
}

ready(){
  echo "Ready check"
  $ready_cmd
}

iso
install
day2
ready
