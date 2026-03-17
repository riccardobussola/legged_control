mkdir -p ~/workspace/src && cd ~/workspace/src

git clone git@github.com:leggedrobotics/ocs2.git
git clone --recurse-submodules https://github.com/leggedrobotics/pinocchio.git
git clone --recurse-submodules https://github.com/leggedrobotics/hpp-fcl.git
git clone https://github.com/leggedrobotics/ocs2_robotic_assets.git

run_legged_control_container

glxinfo -B

source /opt/ros/noetic/setup.bash
catkin init && catkin config --extend /opt/ros/noetic && \
catkin config --cmake-args \
    -DCMAKE_BUILD_TYPE=RelWithDebInfo \
    -DCMAKE_EXPORT_COMPILE_COMMANDS=ON

catkin build ocs2_legged_robot_ros ocs2_self_collision_visualization
catkin build legged_controllers legged_unitree_description

source devel/setup.bash
