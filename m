From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: 3.4.3 -> 3.4.4
Date: Fri, 30 Nov 2018 22:06:19 +0000
Message-ID: <51021.c443354063@nixpkgs.nixlore.dev>
In-Reply-To: <51021@nixpkgs.nixlore.dev>
References: <51021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51021#issuecomment-443354063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51021&attempt_id=71cb96dc-b13d-4eb0-b0fa-ac9f1758aef7)

Attempted: pythonPackages.opencv3

Partial log (click to expand)
```
shrinking /nix/store/pwcynhlzy8ymzgzfqi6kiim3s3n2q6pd-opencv-3.4.4/lib/libopencv_sfm.so.3.4.4
shrinking /nix/store/pwcynhlzy8ymzgzfqi6kiim3s3n2q6pd-opencv-3.4.4/lib/libopencv_stereo.so.3.4.4
shrinking /nix/store/pwcynhlzy8ymzgzfqi6kiim3s3n2q6pd-opencv-3.4.4/lib/libopencv_hdf.so.3.4.4
shrinking /nix/store/pwcynhlzy8ymzgzfqi6kiim3s3n2q6pd-opencv-3.4.4/lib/libopencv_img_hash.so.3.4.4
shrinking /nix/store/pwcynhlzy8ymzgzfqi6kiim3s3n2q6pd-opencv-3.4.4/lib/libopencv_dnn.so.3.4.4
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pwcynhlzy8ymzgzfqi6kiim3s3n2q6pd-opencv-3.4.4/lib  /nix/store/pwcynhlzy8ymzgzfqi6kiim3s3n2q6pd-opencv-3.4.4/bin
patching script interpreter paths in /nix/store/pwcynhlzy8ymzgzfqi6kiim3s3n2q6pd-opencv-3.4.4
/nix/store/pwcynhlzy8ymzgzfqi6kiim3s3n2q6pd-opencv-3.4.4/bin/setup_vars_opencv3.sh: interpreter directive changed from "/bin/bash" to "/nix/store/az8gqspcfqr3fdhkscz60qhjnxdh5ggs-bash-4.4-p23/bin/bash"
checking for references to /build/ in /nix/store/pwcynhlzy8ymzgzfqi6kiim3s3n2q6pd-opencv-3.4.4...
```
