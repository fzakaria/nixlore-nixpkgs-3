From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: 3.4.3 -> 3.4.4
Date: Sun, 25 Nov 2018 10:49:39 +0000
Message-ID: <51021.c441431264@nixpkgs.nixlore.dev>
In-Reply-To: <51021@nixpkgs.nixlore.dev>
References: <51021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51021#issuecomment-441431264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51021&attempt_id=c31860d2-3df6-4837-b84d-adb5be4dbc82)

Attempted: opencv3

Partial log (click to expand)
```
make[2]: *** [modules/dnn/CMakeFiles/opencv_dnn.dir/build.make:143: modules/dnn/CMakeFiles/opencv_dnn.dir/opencv-caffe.pb.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:3132: modules/dnn/CMakeFiles/opencv_dnn.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 51%] Building CXX object modules/xphoto/CMakeFiles/opencv_xphoto.dir/src/learning_based_color_balance.cpp.o
[ 52%] Building CXX object modules/xphoto/CMakeFiles/opencv_xphoto.dir/src/simple_color_balance.cpp.o
[ 52%] Linking CXX shared library ../../lib/libopencv_xphoto.dylib
[ 52%] Built target opencv_xphoto
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/r39y9bn7l6rqd4bzb22x4bx47bx7ms5z-opencv-3.4.4.drv' failed with exit code 2
error: build of '/nix/store/r39y9bn7l6rqd4bzb22x4bx47bx7ms5z-opencv-3.4.4.drv' failed
```
