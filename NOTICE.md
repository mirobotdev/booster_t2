# NOTICE

booster_t2
Copyright 2026 MiRobot Global Pty Ltd

This repository contains software developed by MiRobot Global Pty Ltd, licensed under the Apache License 2.0 (see `LICENSE`), together with third-party software from Booster Robotics Technology Co., Ltd, which is distributed under its own licence terms as listed below.

## Third-party components

### Included as copies (git subtree, unmodified)

| Path | Source | Copyright | Licence |
|---|---|---|---|
| `upstream/booster_robotics_sdk` | https://github.com/BoosterRobotics/booster_robotics_sdk | © 2024 Booster Robotics Technology Co., Ltd | Apache-2.0 (`upstream/booster_robotics_sdk/LICENSE`) |
| `upstream/booster_train` | https://github.com/BoosterRobotics/booster_train | © 2025 Booster Robotics Technology Co., Ltd | Apache-2.0 (`upstream/booster_train/LICENSE`) |
| `upstream/booster_deploy` | https://github.com/BoosterRobotics/booster_deploy | © 2025 Booster Robotics Technology Co., Ltd | Apache-2.0 (`upstream/booster_deploy/LICENSE`) |
| `upstream/booster_robotics_sdk_ros2` | https://github.com/BoosterRobotics/booster_robotics_sdk_ros2 | © Booster Robotics Technology Co., Ltd | Apache-2.0 (`upstream/booster_robotics_sdk_ros2/LICENSE`); `booster_ros2_interface/package.xml` declares MIT |

`booster_robotics_sdk` builds on eProsima Fast DDS (https://github.com/eProsima/Fast-DDS, Apache-2.0).

### Referenced as submodules (not copied; fetched from the original repository)

| Path | Source | Licence |
|---|---|---|
| `upstream/booster_teleop` | https://github.com/BoosterRobotics/booster_teleop | Apache-2.0; its `third_party/` folder contains third-party VR and motion-capture libraries under their own terms |
| `upstream/booster_assets` | https://github.com/BoosterRobotics/booster_assets | BSD-3-Clause |

## Modifications

None. The copies under `upstream/` are unmodified snapshots of the original repositories; each squash commit records the exact upstream commit it was taken from. Any future MiRobot changes to these files will be listed here.
