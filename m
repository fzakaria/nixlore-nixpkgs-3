From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Fri, 30 Nov 2018 21:55:00 +0000
Message-ID: <51027.c443351410@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#issuecomment-443351410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51027&attempt_id=5cf7ef60-c670-4f7c-a49d-a8fdc926f5c9)

Attempted: pythonPackages.opencv4

Partial log (click to expand)
```
shrinking /nix/store/jnkij9h6xflbdinqykwvplkbc0wyy1w5-opencv-4.0.0/lib/libopencv_ml.so.4.0.0
shrinking /nix/store/jnkij9h6xflbdinqykwvplkbc0wyy1w5-opencv-4.0.0/lib/libopencv_imgproc.so.4.0.0
shrinking /nix/store/jnkij9h6xflbdinqykwvplkbc0wyy1w5-opencv-4.0.0/lib/libopencv_hdf.so.4.0.0
shrinking /nix/store/jnkij9h6xflbdinqykwvplkbc0wyy1w5-opencv-4.0.0/lib/libopencv_flann.so.4.0.0
shrinking /nix/store/jnkij9h6xflbdinqykwvplkbc0wyy1w5-opencv-4.0.0/lib/libopencv_core.so.4.0.0
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jnkij9h6xflbdinqykwvplkbc0wyy1w5-opencv-4.0.0/lib  /nix/store/jnkij9h6xflbdinqykwvplkbc0wyy1w5-opencv-4.0.0/bin
patching script interpreter paths in /nix/store/jnkij9h6xflbdinqykwvplkbc0wyy1w5-opencv-4.0.0
/nix/store/jnkij9h6xflbdinqykwvplkbc0wyy1w5-opencv-4.0.0/bin/setup_vars_opencv4.sh: interpreter directive changed from "/bin/bash" to "/nix/store/bsb6596kk4fp20hyl9yl55xwv1ax4b6s-bash-4.4-p23/bin/bash"
checking for references to /build/ in /nix/store/jnkij9h6xflbdinqykwvplkbc0wyy1w5-opencv-4.0.0...
```
