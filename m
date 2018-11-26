From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: 3.4.3 -> 3.4.4
Date: Mon, 26 Nov 2018 10:25:43 +0000
Message-ID: <51021.c441589927@nixpkgs.nixlore.dev>
In-Reply-To: <51021@nixpkgs.nixlore.dev>
References: <51021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51021#issuecomment-441589927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51021&attempt_id=4aa61f41-564a-4d72-abce-0634d21996b4)

Attempted: opencv3

Partial log (click to expand)
```
shrinking /nix/store/4l2pnvza6jf4lzx7rr282v4q712qg1wi-opencv-3.4.4/lib/libopencv_ml.so.3.4.4
shrinking /nix/store/4l2pnvza6jf4lzx7rr282v4q712qg1wi-opencv-3.4.4/lib/libopencv_imgproc.so.3.4.4
shrinking /nix/store/4l2pnvza6jf4lzx7rr282v4q712qg1wi-opencv-3.4.4/lib/libopencv_hdf.so.3.4.4
shrinking /nix/store/4l2pnvza6jf4lzx7rr282v4q712qg1wi-opencv-3.4.4/lib/libopencv_flann.so.3.4.4
shrinking /nix/store/4l2pnvza6jf4lzx7rr282v4q712qg1wi-opencv-3.4.4/lib/libopencv_core.so.3.4.4
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4l2pnvza6jf4lzx7rr282v4q712qg1wi-opencv-3.4.4/lib  /nix/store/4l2pnvza6jf4lzx7rr282v4q712qg1wi-opencv-3.4.4/bin
patching script interpreter paths in /nix/store/4l2pnvza6jf4lzx7rr282v4q712qg1wi-opencv-3.4.4
/nix/store/4l2pnvza6jf4lzx7rr282v4q712qg1wi-opencv-3.4.4/bin/setup_vars_opencv3.sh: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/4l2pnvza6jf4lzx7rr282v4q712qg1wi-opencv-3.4.4...
```
