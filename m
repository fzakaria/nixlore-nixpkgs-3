From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Sun, 25 Nov 2018 14:27:41 +0000
Message-ID: <51027.c441444545@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#issuecomment-441444545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51027&attempt_id=68d3be55-0f9a-434c-a51f-a5c287f94be6)

Attempted: opencv4

Partial log (click to expand)
```
shrinking /nix/store/bwsvw1kmrjafl2116cbwgimp8lyggd1b-opencv-4.0.0/lib/libopencv_ml.so.4.0.0
shrinking /nix/store/bwsvw1kmrjafl2116cbwgimp8lyggd1b-opencv-4.0.0/lib/libopencv_imgproc.so.4.0.0
shrinking /nix/store/bwsvw1kmrjafl2116cbwgimp8lyggd1b-opencv-4.0.0/lib/libopencv_hdf.so.4.0.0
shrinking /nix/store/bwsvw1kmrjafl2116cbwgimp8lyggd1b-opencv-4.0.0/lib/libopencv_flann.so.4.0.0
shrinking /nix/store/bwsvw1kmrjafl2116cbwgimp8lyggd1b-opencv-4.0.0/lib/libopencv_core.so.4.0.0
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bwsvw1kmrjafl2116cbwgimp8lyggd1b-opencv-4.0.0/lib  /nix/store/bwsvw1kmrjafl2116cbwgimp8lyggd1b-opencv-4.0.0/bin
patching script interpreter paths in /nix/store/bwsvw1kmrjafl2116cbwgimp8lyggd1b-opencv-4.0.0
/nix/store/bwsvw1kmrjafl2116cbwgimp8lyggd1b-opencv-4.0.0/bin/setup_vars_opencv4.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/bwsvw1kmrjafl2116cbwgimp8lyggd1b-opencv-4.0.0...
```
