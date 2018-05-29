From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Tue, 29 May 2018 04:00:44 +0000
Message-ID: <41165.c392646356@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#issuecomment-392646356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41165&attempt_id=8ff8e57a-cdc6-4b2b-9412-822a4c36c468)

Attempted: qemu_test

Partial log (click to expand)
```
CC      libavcodec/aacenc_tns.o
CC      libavcodec/aacenctab.o
HOSTCC  libavcodec/aacps_fixed_tablegen.o
/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash: gcc: command not found
make: *** [ffbuild/common.mak:152: libavcodec/aacps_fixed_tablegen.o] Error 127
make: *** Waiting for unfinished jobs....
builder for '/nix/store/xsvcfml2m4imhagn2pcwphr2fhh0zkq2-ffmpeg-3.4.2.drv' failed with exit code 2
cannot build derivation '/nix/store/y8kp09p11rzs70z7yi09w14ycxcnh3x1-nixos-test-encode-video.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wldfgfaiydxq8mskh8ac0j7kimpxf2wq-qemu-for-nixos-tests-2.12.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wldfgfaiydxq8mskh8ac0j7kimpxf2wq-qemu-for-nixos-tests-2.12.0.drv' failed
```
