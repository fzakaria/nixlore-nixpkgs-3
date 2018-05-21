From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.11.0 -> 2.11.1
Date: Mon, 21 May 2018 00:09:09 +0000
Message-ID: <40851.c390523493@nixpkgs.nixlore.dev>
In-Reply-To: <40851@nixpkgs.nixlore.dev>
References: <40851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40851#issuecomment-390523493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40851&attempt_id=748837cb-3b77-467f-88d1-c771b59c16bd)

Attempted: librealsense

Partial log (click to expand)
```
FAILED: third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/rostime/src/duration.cpp.o
/nix/store/1biwi46m53fm0h24i6pv8gax0x3xsmsx-gcc-wrapper-7.3.0/bin/g++  -DBUILD_EASYLOGGINGPP -DHWM_OVER_XU -DRS2_USE_V4L2_BACKEND -DUNICODE -isystem /nix/store/mn783a6nvhkipjymzd6k3b2mrkby05m9-libusb-1.0.22-dev/include/libusb-1.0 -I../third-party/realsense-file/rosbag/console_bridge/include -I../third-party/realsense-file/rosbag/cpp_common/include -I../third-party/realsense-file/rosbag/rosbag_storage/include -I../third-party/realsense-file/rosbag/roscpp_serialization/include -I../third-party/realsense-file/rosbag/rostime/include -I../third-party/realsense-file/rosbag/roscpp_traits/include -I../third-party/realsense-file/rosbag/roslz4/include -I../third-party/realsense-file/rosbag/msgs -I../third-party/realsense-file/boost -I../third-party/realsense-file/lz4/lib -std=c++11 -pthread -fPIC -pedantic -g -Wno-missing-field-initializers -Wno-switch -Wno-multichar -Wsequence-point -Wformat-security -mssse3 -O3 -DNDEBUG -MD -MT third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/rostime/src/duration.cpp.o -MF third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/rostime/src/duration.cpp.o.d -o third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/rostime/src/duration.cpp.o -c ../third-party/realsense-file/rosbag/rostime/src/duration.cpp
g++: error: unrecognized command line option '-mssse3'
[84/87] Building C object third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/roslz4/src/xxhash.c.o
FAILED: third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/roslz4/src/xxhash.c.o
/nix/store/1biwi46m53fm0h24i6pv8gax0x3xsmsx-gcc-wrapper-7.3.0/bin/gcc -DBUILD_EASYLOGGINGPP -DHWM_OVER_XU -DRS2_USE_V4L2_BACKEND -DUNICODE -isystem /nix/store/mn783a6nvhkipjymzd6k3b2mrkby05m9-libusb-1.0.22-dev/include/libusb-1.0 -I../third-party/realsense-file/rosbag/console_bridge/include -I../third-party/realsense-file/rosbag/cpp_common/include -I../third-party/realsense-file/rosbag/rosbag_storage/include -I../third-party/realsense-file/rosbag/roscpp_serialization/include -I../third-party/realsense-file/rosbag/rostime/include -I../third-party/realsense-file/rosbag/roscpp_traits/include -I../third-party/realsense-file/rosbag/roslz4/include -I../third-party/realsense-file/rosbag/msgs -I../third-party/realsense-file/boost -I../third-party/realsense-file/lz4/lib -pthread   -fPIC -pedantic -g -D_BSD_SOURCE   -mssse3 -O3 -DNDEBUG -MD -MT third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/roslz4/src/xxhash.c.o -MF third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/roslz4/src/xxhash.c.o.d -o third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/roslz4/src/xxhash.c.o   -c ../third-party/realsense-file/rosbag/roslz4/src/xxhash.c
gcc: error: unrecognized command line option '-mssse3'
ninja: build stopped: subcommand failed.
builder for '/nix/store/6nvigv0w4yhnmv7mvpa8d5yb1r4lsyb2-librealsense-2.11.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/6nvigv0w4yhnmv7mvpa8d5yb1r4lsyb2-librealsense-2.11.1.drv' failed
```
