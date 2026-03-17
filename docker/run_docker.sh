#!/bin/bash

git_args() {
  echo "
    -v ${HOME}/.gitconfig:/root/.gitconfig
    -v ${HOME}/.ssh:/root/.ssh:ro
  "
}

run_legged_control_container()
{
  XSOCK=/tmp/.X11-unix
  XAUTH=/tmp/.docker.xauth

  # Default workspace path
  DEFAULT_WORKSPACE_PATH="${HOME}/workspace/"
  
  # Use the argument as workspace path if provided, otherwise use default
  WORKSPACE_PATH=${1:-$DEFAULT_WORKSPACE_PATH}

  if [ -d $XAUTH ]; then
  rm -rf $XAUTH
  touch $XAUTH
  fi

  if [ ! -f $XAUTH ]; then
      touch $XAUTH
  fi

  xauth nlist $DISPLAY | sed -e 's/^..../ffff/' | xauth -f $XAUTH nmerge -

  NAMESTR="--name legged_control"

  docker run --rm -it --network=host \
      --device /dev/dri:/dev/dri \
      --device /dev/input:/dev/input \
      -e DISPLAY=$DISPLAY \
      -e XAUTHORITY=$XAUTH \
      -v $XSOCK:$XSOCK \
      -v $XAUTH:$XAUTH \
      $(git_args) \
      -v ${WORKSPACE_PATH}:/ros_ws/ \
      -v ${WORKSPACE_PATH}/tmp/legged_control/:/tmp/legged_control/ \
      --name legged_control \
      legged_control
}

join_legged_control_container()
{
  docker exec -it legged_control bash
}
