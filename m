From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: 3.4.3 -> 3.4.4
Date: Sun, 25 Nov 2018 10:44:07 +0000
Message-ID: <51021.c441431002@nixpkgs.nixlore.dev>
In-Reply-To: <51021@nixpkgs.nixlore.dev>
References: <51021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51021#issuecomment-441431002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51021&attempt_id=fb0ea97d-d451-4e0b-a19f-b2d186e1869a)

Attempted: opencv3

Partial log (click to expand)
```
shrinking /nix/store/bq2vlp2csa1ysvgbndmgrb5am4q3n61k-opencv-3.4.4/lib/libopencv_ml.so.3.4.4
shrinking /nix/store/bq2vlp2csa1ysvgbndmgrb5am4q3n61k-opencv-3.4.4/lib/libopencv_imgproc.so.3.4.4
shrinking /nix/store/bq2vlp2csa1ysvgbndmgrb5am4q3n61k-opencv-3.4.4/lib/libopencv_hdf.so.3.4.4
shrinking /nix/store/bq2vlp2csa1ysvgbndmgrb5am4q3n61k-opencv-3.4.4/lib/libopencv_flann.so.3.4.4
shrinking /nix/store/bq2vlp2csa1ysvgbndmgrb5am4q3n61k-opencv-3.4.4/lib/libopencv_core.so.3.4.4
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bq2vlp2csa1ysvgbndmgrb5am4q3n61k-opencv-3.4.4/lib  /nix/store/bq2vlp2csa1ysvgbndmgrb5am4q3n61k-opencv-3.4.4/bin
patching script interpreter paths in /nix/store/bq2vlp2csa1ysvgbndmgrb5am4q3n61k-opencv-3.4.4
/nix/store/bq2vlp2csa1ysvgbndmgrb5am4q3n61k-opencv-3.4.4/bin/setup_vars_opencv3.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/bq2vlp2csa1ysvgbndmgrb5am4q3n61k-opencv-3.4.4...
```
