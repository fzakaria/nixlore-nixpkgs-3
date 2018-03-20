From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdk_aac: 0.1.5 -> 0.1.6
Date: Tue, 20 Mar 2018 09:17:53 +0000
Message-ID: <37423.c374527057@nixpkgs.nixlore.dev>
In-Reply-To: <37423@nixpkgs.nixlore.dev>
References: <37423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37423#issuecomment-374527057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37423&attempt_id=94c503d5-0830-4668-b308-d859bdf89c49)

Attempted: fdk_aac

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/0099h9rdih5026gkglxkg9hc1vmzr5by-fdk-aac-0.1.6/include/fdk-aac'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 ./libSYS/include/machine_type.h ./libSYS/include/genericStds.h ./libSYS/include/FDK_audio.h ./libAACenc/include/aacenc_lib.h ./libAACdec/include/aacdecoder_lib.h '/nix/store/0099h9rdih5026gkglxkg9hc1vmzr5by-fdk-aac-0.1.6/include/fdk-aac'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/0099h9rdih5026gkglxkg9hc1vmzr5by-fdk-aac-0.1.6/lib/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 fdk-aac.pc '/nix/store/0099h9rdih5026gkglxkg9hc1vmzr5by-fdk-aac-0.1.6/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-fdk-aac-0.1.6.drv-0/fdk-aac-0.1.6'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0099h9rdih5026gkglxkg9hc1vmzr5by-fdk-aac-0.1.6/lib
patching script interpreter paths in /nix/store/0099h9rdih5026gkglxkg9hc1vmzr5by-fdk-aac-0.1.6
/nix/store/0099h9rdih5026gkglxkg9hc1vmzr5by-fdk-aac-0.1.6
```
