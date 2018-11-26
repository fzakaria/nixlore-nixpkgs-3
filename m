From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: 3.4.3 -> 3.4.4
Date: Mon, 26 Nov 2018 10:21:33 +0000
Message-ID: <51021.c441588693@nixpkgs.nixlore.dev>
In-Reply-To: <51021@nixpkgs.nixlore.dev>
References: <51021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51021#issuecomment-441588693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51021&attempt_id=8b41fc71-8d8f-45f4-8a80-84388ab734fa)

Attempted: opencv3

Partial log (click to expand)
```
shrinking /nix/store/gqnv2xh7zfyjz6q2fvyqzlxfwsh59asa-opencv-3.4.4/lib/libopencv_sfm.so.3.4.4
shrinking /nix/store/gqnv2xh7zfyjz6q2fvyqzlxfwsh59asa-opencv-3.4.4/lib/libopencv_stereo.so.3.4.4
shrinking /nix/store/gqnv2xh7zfyjz6q2fvyqzlxfwsh59asa-opencv-3.4.4/lib/libopencv_hdf.so.3.4.4
shrinking /nix/store/gqnv2xh7zfyjz6q2fvyqzlxfwsh59asa-opencv-3.4.4/lib/libopencv_img_hash.so.3.4.4
shrinking /nix/store/gqnv2xh7zfyjz6q2fvyqzlxfwsh59asa-opencv-3.4.4/lib/libopencv_dnn.so.3.4.4
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gqnv2xh7zfyjz6q2fvyqzlxfwsh59asa-opencv-3.4.4/lib  /nix/store/gqnv2xh7zfyjz6q2fvyqzlxfwsh59asa-opencv-3.4.4/bin
patching script interpreter paths in /nix/store/gqnv2xh7zfyjz6q2fvyqzlxfwsh59asa-opencv-3.4.4
/nix/store/gqnv2xh7zfyjz6q2fvyqzlxfwsh59asa-opencv-3.4.4/bin/setup_vars_opencv3.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/gqnv2xh7zfyjz6q2fvyqzlxfwsh59asa-opencv-3.4.4...
```
