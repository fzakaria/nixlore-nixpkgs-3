From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: 3.4.3 -> 3.4.4
Date: Mon, 26 Nov 2018 17:46:19 +0000
Message-ID: <51021.c441731493@nixpkgs.nixlore.dev>
In-Reply-To: <51021@nixpkgs.nixlore.dev>
References: <51021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51021#issuecomment-441731493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51021&attempt_id=3d531fdb-e5dd-48d5-92da-a6a711c46947)

Attempted: opencv3

Partial log (click to expand)
```
shrinking /nix/store/jr4l61bvayj6cjq7yi2hhnm6wr8hjfng-opencv-3.4.4/lib/libopencv_sfm.so.3.4.4
shrinking /nix/store/jr4l61bvayj6cjq7yi2hhnm6wr8hjfng-opencv-3.4.4/lib/libopencv_stereo.so.3.4.4
shrinking /nix/store/jr4l61bvayj6cjq7yi2hhnm6wr8hjfng-opencv-3.4.4/lib/libopencv_hdf.so.3.4.4
shrinking /nix/store/jr4l61bvayj6cjq7yi2hhnm6wr8hjfng-opencv-3.4.4/lib/libopencv_img_hash.so.3.4.4
shrinking /nix/store/jr4l61bvayj6cjq7yi2hhnm6wr8hjfng-opencv-3.4.4/lib/libopencv_dnn.so.3.4.4
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jr4l61bvayj6cjq7yi2hhnm6wr8hjfng-opencv-3.4.4/lib  /nix/store/jr4l61bvayj6cjq7yi2hhnm6wr8hjfng-opencv-3.4.4/bin
patching script interpreter paths in /nix/store/jr4l61bvayj6cjq7yi2hhnm6wr8hjfng-opencv-3.4.4
/nix/store/jr4l61bvayj6cjq7yi2hhnm6wr8hjfng-opencv-3.4.4/bin/setup_vars_opencv3.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/jr4l61bvayj6cjq7yi2hhnm6wr8hjfng-opencv-3.4.4...
```
