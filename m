From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-6 -> 2.9.5-7
Date: Mon, 24 Sep 2018 15:31:02 +0000
Message-ID: <47274.c424017722@nixpkgs.nixlore.dev>
In-Reply-To: <47274@nixpkgs.nixlore.dev>
References: <47274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47274#issuecomment-424017722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47274&attempt_id=ae8ce23f-800e-4f39-ade9-c0d45ebf2632)

Attempted: testssl

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m8jyc259x50lv0bg1vpsywmchwa1r50j-testssl.sh-2.9.5-7
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m8jyc259x50lv0bg1vpsywmchwa1r50j-testssl.sh-2.9.5-7/bin
patching script interpreter paths in /nix/store/m8jyc259x50lv0bg1vpsywmchwa1r50j-testssl.sh-2.9.5-7
/nix/store/m8jyc259x50lv0bg1vpsywmchwa1r50j-testssl.sh-2.9.5-7/bin/.testssl.sh-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/m8jyc259x50lv0bg1vpsywmchwa1r50j-testssl.sh-2.9.5-7...
/nix/store/m8jyc259x50lv0bg1vpsywmchwa1r50j-testssl.sh-2.9.5-7
```
