From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Tue, 29 May 2018 02:15:39 +0000
Message-ID: <41165.c392633928@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#issuecomment-392633928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41165&attempt_id=2e18cd02-dd7e-4c98-944d-336b01ae518b)

Attempted: qemu_test

Partial log (click to expand)
```
CC      libavcodec/aacenctab.o
HOSTCC  libavcodec/aacps_fixed_tablegen.o
/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash: gcc: command not found
make: *** [ffbuild/common.mak:152: libavcodec/aacps_fixed_tablegen.o] Error 127
make: *** Waiting for unfinished jobs....
2 warnings generated.
builder for '/nix/store/xsvcfml2m4imhagn2pcwphr2fhh0zkq2-ffmpeg-3.4.2.drv' failed with exit code 2
cannot build derivation '/nix/store/c1vahagnxmg7kzy28l214j3298x92cx4-nixos-test-encode-video.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s9p0rl04rgw215hwfvn4sdmz7gjvinky-qemu-for-nixos-tests-2.12.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/s9p0rl04rgw215hwfvn4sdmz7gjvinky-qemu-for-nixos-tests-2.12.0.drv' failed
```
