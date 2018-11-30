From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: 3.4.3 -> 3.4.4
Date: Fri, 30 Nov 2018 22:30:42 +0000
Message-ID: <51021.c443359313@nixpkgs.nixlore.dev>
In-Reply-To: <51021@nixpkgs.nixlore.dev>
References: <51021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51021#issuecomment-443359313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51021&attempt_id=c4f5615a-7217-42bc-85b5-b0f004d3b21a)

Attempted: opencv3

Partial log (click to expand)
```
shrinking /nix/store/8difb0xfxnl1bna8axdxvrnfdnb5bf3z-opencv-3.4.4/lib/libopencv_ml.so.3.4.4
shrinking /nix/store/8difb0xfxnl1bna8axdxvrnfdnb5bf3z-opencv-3.4.4/lib/libopencv_imgproc.so.3.4.4
shrinking /nix/store/8difb0xfxnl1bna8axdxvrnfdnb5bf3z-opencv-3.4.4/lib/libopencv_hdf.so.3.4.4
shrinking /nix/store/8difb0xfxnl1bna8axdxvrnfdnb5bf3z-opencv-3.4.4/lib/libopencv_flann.so.3.4.4
shrinking /nix/store/8difb0xfxnl1bna8axdxvrnfdnb5bf3z-opencv-3.4.4/lib/libopencv_core.so.3.4.4
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8difb0xfxnl1bna8axdxvrnfdnb5bf3z-opencv-3.4.4/lib  /nix/store/8difb0xfxnl1bna8axdxvrnfdnb5bf3z-opencv-3.4.4/bin
patching script interpreter paths in /nix/store/8difb0xfxnl1bna8axdxvrnfdnb5bf3z-opencv-3.4.4
/nix/store/8difb0xfxnl1bna8axdxvrnfdnb5bf3z-opencv-3.4.4/bin/setup_vars_opencv3.sh: interpreter directive changed from "/bin/bash" to "/nix/store/bsb6596kk4fp20hyl9yl55xwv1ax4b6s-bash-4.4-p23/bin/bash"
checking for references to /build/ in /nix/store/8difb0xfxnl1bna8axdxvrnfdnb5bf3z-opencv-3.4.4...
```
