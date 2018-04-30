From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gllvm: 2018-02-09 -> 2018-04-28 (~= 1.0.2)
Date: Mon, 30 Apr 2018 16:19:20 +0000
Message-ID: <39723.c385449896@nixpkgs.nixlore.dev>
In-Reply-To: <39723@nixpkgs.nixlore.dev>
References: <39723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39723#issuecomment-385449896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39723&attempt_id=d349f86a-0080-41eb-88e5-3cceab2bb416)

Attempted: gllvm

Partial log (click to expand)
```
/private/tmp/nix-build-gllvm-2018-04-28.drv-0/go /private/tmp/nix-build-gllvm-2018-04-28.drv-0
/private/tmp/nix-build-gllvm-2018-04-28.drv-0
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9v8jkz0qcjayq2lbhjbb1d6nl22dhji8-gllvm-2018-04-28-bin/bin
patching script interpreter paths in /nix/store/9v8jkz0qcjayq2lbhjbb1d6nl22dhji8-gllvm-2018-04-28-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/p3ij2niplvwarg7bw2h1awbfda1zrsj5-gllvm-2018-04-28
/nix/store/p3ij2niplvwarg7bw2h1awbfda1zrsj5-gllvm-2018-04-28/share/go/src/github.com/SRI-CSL/gllvm/.travis/test.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -x"
/nix/store/9v8jkz0qcjayq2lbhjbb1d6nl22dhji8-gllvm-2018-04-28-bin
```
