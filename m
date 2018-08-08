From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librealsense: 2.13.0 -> 2.14.1
Date: Wed, 08 Aug 2018 20:49:47 +0000
Message-ID: <44755.c411547512@nixpkgs.nixlore.dev>
In-Reply-To: <44755@nixpkgs.nixlore.dev>
References: <44755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44755#issuecomment-411547512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44755&attempt_id=17e6d1dc-c1ff-4781-be0f-091434a0f7fd)

Attempted: librealsense

Partial log (click to expand)
```
FAILED: third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/rostime/src/time.cpp.o
/nix/store/fsskx0fm0ycmvp1wl2lhq4hghykkhi0q-gcc-wrapper-7.3.0/bin/g++  -DBUILD_EASYLOGGINGPP -DHWM_OVER_XU -DRS2_USE_V4L2_BACKEND -DUNICODE -isystem /nix/store/pb4s9xkyl6xmbalx5n3pz6avyrpahzr1-libusb-1.0.22-dev/include/libusb-1.0 -I../third-party/realsense-file/rosbag/console_bridge/include -I../third-party/realsense-file/rosbag/cpp_common/include -I../third-party/realsense-file/rosbag/rosbag_storage/include -I../third-party/realsense-file/rosbag/roscpp_serialization/include -I../third-party/realsense-file/rosbag/rostime/include -I../third-party/realsense-file/rosbag/roscpp_traits/include -I../third-party/realsense-file/rosbag/roslz4/include -I../third-party/realsense-file/rosbag/msgs -I../third-party/realsense-file/boost -I../third-party/realsense-file/lz4/lib -pthread -fPIC -pedantic -g -Wno-missing-field-initializers -Wno-switch -Wno-multichar -Wsequence-point -Wformat-security -mssse3 -O3 -DNDEBUG   -std=gnu++11 -MD -MT third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/rostime/src/time.cpp.o -MF third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/rostime/src/time.cpp.o.d -o third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/rostime/src/time.cpp.o -c ../third-party/realsense-file/rosbag/rostime/src/time.cpp
g++: error: unrecognized command line option '-mssse3'
[84/87] Building CXX object third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/roscpp_serialization/src/serialization.cpp.o
FAILED: third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/roscpp_serialization/src/serialization.cpp.o
/nix/store/fsskx0fm0ycmvp1wl2lhq4hghykkhi0q-gcc-wrapper-7.3.0/bin/g++  -DBUILD_EASYLOGGINGPP -DHWM_OVER_XU -DRS2_USE_V4L2_BACKEND -DUNICODE -isystem /nix/store/pb4s9xkyl6xmbalx5n3pz6avyrpahzr1-libusb-1.0.22-dev/include/libusb-1.0 -I../third-party/realsense-file/rosbag/console_bridge/include -I../third-party/realsense-file/rosbag/cpp_common/include -I../third-party/realsense-file/rosbag/rosbag_storage/include -I../third-party/realsense-file/rosbag/roscpp_serialization/include -I../third-party/realsense-file/rosbag/rostime/include -I../third-party/realsense-file/rosbag/roscpp_traits/include -I../third-party/realsense-file/rosbag/roslz4/include -I../third-party/realsense-file/rosbag/msgs -I../third-party/realsense-file/boost -I../third-party/realsense-file/lz4/lib -pthread -fPIC -pedantic -g -Wno-missing-field-initializers -Wno-switch -Wno-multichar -Wsequence-point -Wformat-security -mssse3 -O3 -DNDEBUG   -std=gnu++11 -MD -MT third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/roscpp_serialization/src/serialization.cpp.o -MF third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/roscpp_serialization/src/serialization.cpp.o.d -o third-party/realsense-file/CMakeFiles/realsense-file.dir/rosbag/roscpp_serialization/src/serialization.cpp.o -c ../third-party/realsense-file/rosbag/roscpp_serialization/src/serialization.cpp
g++: error: unrecognized command line option '-mssse3'
ninja: build stopped: subcommand failed.
builder for '/nix/store/lk5xkhgyxkiw5zsifj8r8lcan4g9816s-librealsense-2.14.1.drv' failed with exit code 1
error: build of '/nix/store/lk5xkhgyxkiw5zsifj8r8lcan4g9816s-librealsense-2.14.1.drv' failed
```
