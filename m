From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glxinfo: add eglinfo binary
Date: Wed, 20 May 2020 21:49:37 +0000
Message-ID: <84110.r415739459@nixpkgs.nixlore.dev>
In-Reply-To: <84110@nixpkgs.nixlore.dev>
References: <84110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84110#pullrequestreview-415739459
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64
- [x] executables tested on x86_64
- [ ] all depending packages build

Result of `nixpkgs-review pr 84110` [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:
- lutris

- lutris-free

- lutris-unwrapped

- playonlinux

  5 packages failed to build:
- gazebo (gazeboSimulator.gazebo6)

- gazebo-headless (gazeboSimulator.gazebo6-headless)

- gazeboSimulator.gazebo7

- gazeboSimulator.gazebo7-headless

- linux-steam-integration

  23 packages built:
- android-studio (androidStudioPackages.stable)

- androidStudioPackages.beta

- androidStudioPackages.canary

- androidStudioPackages.dev

- driversi686Linux.glxinfo

- glxinfo

- kodi

- kodi-gbm

- kodi-wayland

- kodiGBM

- kodiPlain (kodiPlugins.kodi)

- kodiPlainWayland

- kodiPlugins.inputstream-adaptive

- kodiPlugins.joystick

- kodiPlugins.kodi-platform

- kodiPlugins.pvr-hdhomerun

- kodiPlugins.pvr-hts

- kodiPlugins.pvr-iptvsimple

- kodiPlugins.steam-controller

- kodiPlugins.steam-launcher

- kodiPlugins.vfs-libarchive

- kodiPlugins.vfs-sftp

- steam

The 5 failing dependencies are unrelated. The gazebo packages have broken dependencies and `linux-steam-integration` fails on its own #88460 :shrug:

I believe this change is okay to merge :+1:

Reviewed-by: puzzlewolf <puzzlewolf@users.noreply.github.com>
