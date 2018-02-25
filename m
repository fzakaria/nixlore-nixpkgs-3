From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certstrap: 1.0.1 -> 1.1.1
Date: Sun, 25 Feb 2018 22:30:16 +0000
Message-ID: <35586.c368351274@nixpkgs.nixlore.dev>
In-Reply-To: <35586@nixpkgs.nixlore.dev>
References: <35586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35586#issuecomment-368351274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35586&attempt_id=a2addd6a-e44b-44fd-9622-ce8f3bad5a01)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/khn913469ayzyfpbw3m2q3filq227ix0-certstrap-1.1.1-bin/bin
patching script interpreter paths in /nix/store/khn913469ayzyfpbw3m2q3filq227ix0-certstrap-1.1.1-bin
checking for references to /build in /nix/store/khn913469ayzyfpbw3m2q3filq227ix0-certstrap-1.1.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/85q56rwrjac53pnvjjrhb97h8k4k680n-certstrap-1.1.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/85q56rwrjac53pnvjjrhb97h8k4k680n-certstrap-1.1.1
/nix/store/85q56rwrjac53pnvjjrhb97h8k4k680n-certstrap-1.1.1/share/go/src/github.com/square/certstrap/build: interpreter directive changed from "/bin/bash -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -e"
/nix/store/85q56rwrjac53pnvjjrhb97h8k4k680n-certstrap-1.1.1/share/go/src/github.com/square/certstrap/test: interpreter directive changed from "/bin/bash -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -e"
checking for references to /build in /nix/store/85q56rwrjac53pnvjjrhb97h8k4k680n-certstrap-1.1.1...
/nix/store/khn913469ayzyfpbw3m2q3filq227ix0-certstrap-1.1.1-bin
```
