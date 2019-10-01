From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librealsense: 2.25.0 -> 2.29.0
Date: Tue, 01 Oct 2019 01:35:26 +0000
Message-ID: <69657.c536820404@nixpkgs.nixlore.dev>
In-Reply-To: <69657@nixpkgs.nixlore.dev>
References: <69657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69657#issuecomment-536820404
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could probably use some multi-output love

```
[nix-shell:~/.cache/nix-review/pr-69657]$ tree ./results/librealsense
./results/librealsense
├── include
│   └── librealsense2
│       ├── h
│       │   ├── rs_advanced_mode_command.h
│       │   ├── rs_config.h
│       │   ├── rs_context.h
│       │   ├── rs_device.h
│       │   ├── rs_frame.h
│       │   ├── rs_internal.h
│       │   ├── rs_option.h
│       │   ├── rs_pipeline.h
│       │   ├── rs_processing.h
│       │   ├── rs_record_playback.h
│       │   ├── rs_sensor.h
│       │   └── rs_types.h
│       ├── hpp
│       │   ├── rs_context.hpp
│       │   ├── rs_device.hpp
│       │   ├── rs_export.hpp
│       │   ├── rs_frame.hpp
│       │   ├── rs_internal.hpp
│       │   ├── rs_options.hpp
│       │   ├── rs_pipeline.hpp
│       │   ├── rs_processing.hpp
│       │   ├── rs_record_playback.hpp
│       │   ├── rs_sensor.hpp
│       │   └── rs_types.hpp
│       ├── rs_advanced_mode.h
│       ├── rs_advanced_mode.hpp
│       ├── rs.h
│       ├── rs.hpp
│       └── rsutil.h
└── lib
    ├── cmake
    │   └── realsense2
    │       ├── realsense2Config.cmake
    │       ├── realsense2ConfigVersion.cmake
    │       ├── realsense2Targets.cmake
    │       └── realsense2Targets-release.cmake
    ├── librealsense2.so -> librealsense2.so.2.28
    ├── librealsense2.so.2.28 -> librealsense2.so.2.28.0
    ├── librealsense2.so.2.28.0
    ├── librealsense-file.a
    └── pkgconfig
        └── realsense2.pc

8 directories, 37 files

```
