From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: 3.4.3 -> 3.4.4
Date: Mon, 26 Nov 2018 17:43:43 +0000
Message-ID: <51021.c441730638@nixpkgs.nixlore.dev>
In-Reply-To: <51021@nixpkgs.nixlore.dev>
References: <51021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51021#issuecomment-441730638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51021&attempt_id=33487778-cbbe-4950-8ff6-a2b00e6a23ad)

Attempted: opencv3

Partial log (click to expand)
```
 }
 ^
compilation terminated.
make[2]: *** [modules/ccalib/CMakeFiles/opencv_ccalib.dir/build.make:89: modules/ccalib/CMakeFiles/opencv_ccalib.dir/src/omnidir.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:5873: modules/ccalib/CMakeFiles/opencv_ccalib.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:7038: modules/ximgproc/CMakeFiles/opencv_ximgproc.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:6211: modules/rgbd/CMakeFiles/opencv_rgbd.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/kwan9f5n021f5zcgwgwjhzj9xmnxc5cv-opencv-3.4.4.drv' failed with exit code 2
error: build of '/nix/store/kwan9f5n021f5zcgwgwjhzj9xmnxc5cv-opencv-3.4.4.drv' failed
```
