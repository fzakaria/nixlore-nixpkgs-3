From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.11.1 -> 2.12.0
Date: Fri, 08 Jun 2018 12:04:08 +0000
Message-ID: <41678.c395740433@nixpkgs.nixlore.dev>
In-Reply-To: <41678@nixpkgs.nixlore.dev>
References: <41678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41678#issuecomment-395740433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41678&attempt_id=a3675feb-29dd-4b90-9630-be171b2d9385)

Attempted: librealsense

Partial log (click to expand)
```
FAILED: CMakeFiles/realsense2.dir/src/image.cpp.o
/nix/store/9sh21njz4kmk50jr4gi9sqqprfvh6r9s-gcc-wrapper-7.3.0/bin/g++  -DBUILD_EASYLOGGINGPP -DELPP_NO_DEFAULT_LOG_FILE -DELPP_THREAD_SAFE -DHWM_OVER_XU -DRS2_USE_V4L2_BACKEND -DUNICODE -Drealsense2_EXPORTS -isystem /nix/store/65q6s8qag4jqqkncrjq5y6rkg08my6g4-libusb-1.0.22-dev/include/libusb-1.0 -I../realsense2 -I../src -I../third-party/realsense-file/rosbag/console_bridge/include -I../third-party/realsense-file/rosbag/cpp_common/include -I../third-party/realsense-file/rosbag/rosbag_storage/include -I../third-party/realsense-file/rosbag/roscpp_serialization/include -I../third-party/realsense-file/rosbag/rostime/include -I../third-party/realsense-file/rosbag/roscpp_traits/include -I../third-party/realsense-file/rosbag/roslz4/include -I../third-party/realsense-file/rosbag/msgs -I../third-party/realsense-file/boost -I../third-party/realsense-file/lz4/lib -I../include -std=c++11 -pthread -fPIC -pedantic -g -Wno-missing-field-initializers -Wno-switch -Wno-multichar -Wsequence-point -Wformat-security -mssse3 -O3 -DNDEBUG -fPIC -MD -MT CMakeFiles/realsense2.dir/src/image.cpp.o -MF CMakeFiles/realsense2.dir/src/image.cpp.o.d -o CMakeFiles/realsense2.dir/src/image.cpp.o -c ../src/image.cpp
g++: error: unrecognized command line option '-mssse3'
[14/87] Building CXX object CMakeFiles/realsense2.dir/src/error-handling.cpp.o
FAILED: CMakeFiles/realsense2.dir/src/error-handling.cpp.o
/nix/store/9sh21njz4kmk50jr4gi9sqqprfvh6r9s-gcc-wrapper-7.3.0/bin/g++  -DBUILD_EASYLOGGINGPP -DELPP_NO_DEFAULT_LOG_FILE -DELPP_THREAD_SAFE -DHWM_OVER_XU -DRS2_USE_V4L2_BACKEND -DUNICODE -Drealsense2_EXPORTS -isystem /nix/store/65q6s8qag4jqqkncrjq5y6rkg08my6g4-libusb-1.0.22-dev/include/libusb-1.0 -I../realsense2 -I../src -I../third-party/realsense-file/rosbag/console_bridge/include -I../third-party/realsense-file/rosbag/cpp_common/include -I../third-party/realsense-file/rosbag/rosbag_storage/include -I../third-party/realsense-file/rosbag/roscpp_serialization/include -I../third-party/realsense-file/rosbag/rostime/include -I../third-party/realsense-file/rosbag/roscpp_traits/include -I../third-party/realsense-file/rosbag/roslz4/include -I../third-party/realsense-file/rosbag/msgs -I../third-party/realsense-file/boost -I../third-party/realsense-file/lz4/lib -I../include -std=c++11 -pthread -fPIC -pedantic -g -Wno-missing-field-initializers -Wno-switch -Wno-multichar -Wsequence-point -Wformat-security -mssse3 -O3 -DNDEBUG -fPIC -MD -MT CMakeFiles/realsense2.dir/src/error-handling.cpp.o -MF CMakeFiles/realsense2.dir/src/error-handling.cpp.o.d -o CMakeFiles/realsense2.dir/src/error-handling.cpp.o -c ../src/error-handling.cpp
g++: error: unrecognized command line option '-mssse3'
ninja: build stopped: subcommand failed.
builder for '/nix/store/67yzafjkwf1s6vcx6md0c01xfzpz4cqj-librealsense-2.12.0.drv' failed with exit code 1
error: build of '/nix/store/67yzafjkwf1s6vcx6md0c01xfzpz4cqj-librealsense-2.12.0.drv' failed
```
