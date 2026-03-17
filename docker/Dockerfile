FROM ubuntu:focal
LABEL Name=ocs2

# Set environment variables
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

ENV TZ=Europe/London 
ARG DEBIAN_FRONTEND=noninteractive

# Workaround: https://askubuntu.com/questions/432604/couldnt-connect-to-accessibility-bus
ENV NO_AT_BRIDGE=1

# Add the kisak-mesa PPA for newer Mesa drivers
# The Mesa drivers installed in Ubuntu 20.04 may not fully support your GPU. Update to a newer Mesa version:
RUN apt-get update && apt-get install -y software-properties-common && \
    add-apt-repository ppa:kisak/kisak-mesa && \
    apt-get update

# Install dependencies and setup environment
RUN apt update && apt install -y \
    gnupg \
    apt-utils \
    build-essential \
    software-properties-common \
    sudo \
    wget \
    git \
    curl \
    vim \
    gdb \
    keyboard-configuration \
    xserver-xorg-video-intel \
    libgl1-mesa-glx \
    libgl1-mesa-dri \
    xserver-xorg-core \
    mesa-utils \
    gedit \
    git-lfs \
    git-cola \
    gitg \
    libpcl-dev \
    libprotobuf-dev \
    libmpfr-dev \
    libgmp-dev \
    libboost-all-dev \
    libmessage-filters-dev \
    protobuf-compiler \
    libzmq3-dev \
    libreadline-dev \
    cmake \
    python3 \
    python3-pip \
    #Eigen 3.3
    libeigen3-dev \
    libglpk-dev \
    # Boost C++ 1.71
    libboost-all-dev \
    # Doxyge
    doxygen doxygen-latex graphviz \
    # Dependencies of hpp-fcl and pinocchio
    liburdfdom-dev liboctomap-dev libassimp-dev \
    checkinstall  \
    # Official examples launch several terminal emulators to form a dashboard
    gnome-terminal \
    dbus-x11 \
    liblcm-dev \
    libcanberra-gtk-module libcanberra-gtk3-module \
    # Json library
    jq \
    # killall
    psmisc \
    htop \
    # joypad
    joystick \
    && rm -rf /var/lib/apt/lists/*

# Setup keys and ROS source list
RUN  wget https://raw.githubusercontent.com/ros/rosdistro/master/ros.asc -O - | apt-key add - && \
echo "deb http://packages.ros.org/ros/ubuntu focal main" > /etc/apt/sources.list.d/ros-latest.list


RUN apt-get update && apt-get install -y \
    # ROS stuff
    ros-noetic-pybind11-catkin python3-catkin-tools \
    ros-noetic-cmake-modules \
    ros-noetic-common-msgs \
    ros-noetic-interactive-markers \
    ros-noetic-tf \
    ros-noetic-urdf \
    ros-noetic-kdl-parser \
    ros-noetic-robot-state-publisher \
    ros-noetic-rviz \
    ros-noetic-rqt-multiplot \
    ros-noetic-realtime-tools \
    ros-noetic-eigen-conversions \
    ros-noetic-angles \
    ros-noetic-filters \
    ros-noetic-gazebo-plugins \
    ros-noetic-hardware-interface \
    ros-noetic-pcl-ros ros-noetic-gazebo-ros-control \
    ros-noetic-tf2-sensor-msgs \
    ros-noetic-tf2-tools \
    ros-noetic-xacro \
    ros-noetic-ros-control \
    ros-noetic-ros-controllers \
    ros-noetic-rosbash \
    ros-noetic-rqt-reconfigure \
    ros-noetic-rqt-controller-manager \
    ros-noetic-plotjuggler-ros \
    ros-noetic-rqt-robot-steering \
    ros-noetic-joint-state-publisher-gui \
    ros-noetic-octomap-msgs \
    ros-noetic-joy \
    ros-noetic-tf2-tools \
    ros-noetic-twist-mux \
    # Prune
    && rm -rf /var/lib/apt/lists/*

RUN wget -qO- https://apt.llvm.org/llvm-snapshot.gpg.key | tee /etc/apt/trusted.gpg.d/apt.llvm.org.asc
RUN echo "deb http://apt.llvm.org/focal/ llvm-toolchain-focal-19 main" >> /etc/apt/sources.list.d/llvm-19.list

# Install Clang 19 
# Language server and formatter 
# Install clangd-19 and clang-format-19
RUN apt update && \
    apt install -y \
    clang-19 \
    libc++-19-dev \
    libc++abi-19-dev \
    clangd-19 \
    clang-format-19 && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /ros_ws

RUN echo "source /ros_ws/devel/setup.bash" >> ~/.bashrc
RUN echo "export DISABLE_ROS1_EOL_WARNINGS=1" >> ~/.bashrc

RUN echo "alias killg='(pgrep gzclient && killall gzclient || \
    echo "gzclient: no process found") && (pgrep gzserver && killall gzserver || \
    echo "gzserver: no process found") && (pgrep rosmaster && killall rosmaster || echo "rosmaster: no process found")'" >> ~/.bashrc


# Change DEFAULT_TIMEOUT_SIGINT from 15.0 to 0.1
RUN sed -i 's/DEFAULT_TIMEOUT_SIGINT *= *15.0/DEFAULT_TIMEOUT_SIGINT = 1.0/'  /opt/ros/noetic/lib/python3/dist-packages/roslaunch/nodeprocess.py
RUN sed -i 's/DEFAULT_TIMEOUT_SIGTERM *= *2.0/DEFAULT_TIMEOUT_SIGTERM = 1.0/'  /opt/ros/noetic/lib/python3/dist-packages/roslaunch/nodeprocess.py
