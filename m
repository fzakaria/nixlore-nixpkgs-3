From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: 3.4.3 -> 3.4.4
Date: Fri, 30 Nov 2018 22:03:39 +0000
Message-ID: <51021.c443353437@nixpkgs.nixlore.dev>
In-Reply-To: <51021@nixpkgs.nixlore.dev>
References: <51021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51021#issuecomment-443353437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51021&attempt_id=7787a298-bedb-4bbc-8ed3-6be70a33698b)

Attempted: pythonPackages.opencv3

Partial log (click to expand)
```
shrinking /nix/store/rc2ipk0b5dqj99kv44x7nm9cp99dvk15-opencv-3.4.4/lib/libopencv_ml.so.3.4.4
shrinking /nix/store/rc2ipk0b5dqj99kv44x7nm9cp99dvk15-opencv-3.4.4/lib/libopencv_imgproc.so.3.4.4
shrinking /nix/store/rc2ipk0b5dqj99kv44x7nm9cp99dvk15-opencv-3.4.4/lib/libopencv_hdf.so.3.4.4
shrinking /nix/store/rc2ipk0b5dqj99kv44x7nm9cp99dvk15-opencv-3.4.4/lib/libopencv_flann.so.3.4.4
shrinking /nix/store/rc2ipk0b5dqj99kv44x7nm9cp99dvk15-opencv-3.4.4/lib/libopencv_core.so.3.4.4
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rc2ipk0b5dqj99kv44x7nm9cp99dvk15-opencv-3.4.4/lib  /nix/store/rc2ipk0b5dqj99kv44x7nm9cp99dvk15-opencv-3.4.4/bin
patching script interpreter paths in /nix/store/rc2ipk0b5dqj99kv44x7nm9cp99dvk15-opencv-3.4.4
/nix/store/rc2ipk0b5dqj99kv44x7nm9cp99dvk15-opencv-3.4.4/bin/setup_vars_opencv3.sh: interpreter directive changed from "/bin/bash" to "/nix/store/bsb6596kk4fp20hyl9yl55xwv1ax4b6s-bash-4.4-p23/bin/bash"
checking for references to /build/ in /nix/store/rc2ipk0b5dqj99kv44x7nm9cp99dvk15-opencv-3.4.4...
```
