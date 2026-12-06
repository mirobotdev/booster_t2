# booster_t2

Booster T2 open-source code, curated by [MiRobot](https://www.mirobot.ai) for **ROKO**, MiRobot's robotics programming IDE.

MiRobot is an authorised Booster Robotics partner. This repository brings the publicly released Booster Robotics code relevant to the **Booster T2** humanoid together in one place, keeps it in sync with the original repositories, and is the base that ROKO integrates with.

> All code under `upstream/` is © Booster Robotics Technology Co., Ltd and is redistributed unmodified under its original licence. See [NOTICE.md](NOTICE.md).

## Getting the code

```bash
git clone --recurse-submodules https://github.com/mirobotdev/booster_t2.git
```

Already cloned without submodules?

```bash
git submodule update --init --recursive
```

## What's inside

| Folder | Original repository | What it is | Licence | How it's included |
|---|---|---|---|---|
| `upstream/booster_robotics_sdk` | [BoosterRobotics/booster_robotics_sdk](https://github.com/BoosterRobotics/booster_robotics_sdk) | C++ SDK for controlling Booster robots (Python SDK via `pip install booster_robotics_sdk_python`) | Apache-2.0 | Copied (subtree) |
| `upstream/booster_train` | [BoosterRobotics/booster_train](https://github.com/BoosterRobotics/booster_train) | RL training tasks for Booster robots on Isaac Lab | Apache-2.0 | Copied (subtree) |
| `upstream/booster_deploy` | [BoosterRobotics/booster_deploy](https://github.com/BoosterRobotics/booster_deploy) | Run the same policy code in simulation and on the real robot | Apache-2.0 | Copied (subtree) |
| `upstream/booster_teleop` | [BoosterRobotics/booster_teleop](https://github.com/BoosterRobotics/booster_teleop) | Whole-body T2 teleoperation with PICO or a Noitom motion-capture suit | Apache-2.0 (bundles third-party VR/mocap libraries) | Linked (submodule; ~430 MB) |
| `upstream/booster_assets` | [BoosterRobotics/booster_assets](https://github.com/BoosterRobotics/booster_assets) | Robot descriptions (URDF/MJCF, meshes) and motion data | BSD-3-Clause | Linked (submodule; ~320 MB) |
| `upstream/booster_robotics_sdk_ros2` | [BoosterRobotics/booster_robotics_sdk_ros2](https://github.com/BoosterRobotics/booster_robotics_sdk_ros2) | ROS 2 messages and services for robot control | Not yet declared upstream | Linked only (submodule) |
| `roko/` | — | MiRobot's ROKO integration for T2 | Apache-2.0 | MiRobot code |

`platform.yaml` is the machine-readable version of this table that ROKO reads.

## Requirements (from Booster's documentation)

- Ubuntu 22.04 LTS, aarch64 or x86_64, gcc 11.4
- ROS 2 Humble for the ROS 2 interface and ROKO
- Teleoperation: Booster firmware newer than 1.8.4 (see `upstream/booster_teleop`)

## Keeping in sync with Booster

A GitHub Action (`.github/workflows/sync-upstream.yml`) runs weekly. It pulls Booster's latest changes into `upstream/` and opens a pull request for review, so nothing changes on `main` without a check. You can also run it by hand from the **Actions** tab, or locally:

```bash
./scripts/sync_upstream.sh
```

Files under `upstream/` are not edited in place. MiRobot fixes to Booster code are offered back to Booster as pull requests, and MiRobot's own work goes in `roko/`.

## Licence

MiRobot's own code in this repository is licensed under the [Apache License 2.0](LICENSE). Code under `upstream/` keeps the licence of its original repository. See [NOTICE.md](NOTICE.md).

"MiRobot" and "ROKO" are trademarks of MiRobot Global Pty Ltd. "Booster", "Booster Robotics" and "T2" belong to Booster Robotics Technology Co., Ltd. The Apache licence grants no trademark rights.
