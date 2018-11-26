From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Mon, 26 Nov 2018 17:43:46 +0000
Message-ID: <51027.c441730658@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#issuecomment-441730658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51027&attempt_id=7c95f4ff-2759-42f0-b479-1650cb39c286)

Attempted: opencv4

Partial log (click to expand)
```
make[1]: *** [CMakeFiles/Makefile2:6594: modules/video/CMakeFiles/pch_Generate_opencv_video.dir/all] Error 2
[ 27%] Built target pch_Generate_opencv_core
[ 27%] Built target pch_Generate_opencv_stitching
[ 27%] Built target pch_Generate_opencv_ximgproc
[ 27%] Built target pch_Generate_opencv_flann
[ 27%] Built target carotene_objs
make[1]: *** [CMakeFiles/Makefile2:8205: modules/sfm/src/libmv/libmv/multiview/CMakeFiles/multiview.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/jpnr6bkq6kn7zm7bvgdvqmlkfy7p4qxp-opencv-4.0.0.drv' failed with exit code 2
error: build of '/nix/store/jpnr6bkq6kn7zm7bvgdvqmlkfy7p4qxp-opencv-4.0.0.drv' failed
```
