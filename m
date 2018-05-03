From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gllvm: 2018-04-28 -> 1.2.0
Date: Thu, 03 May 2018 02:27:20 +0000
Message-ID: <39900.c386176444@nixpkgs.nixlore.dev>
In-Reply-To: <39900@nixpkgs.nixlore.dev>
References: <39900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39900#issuecomment-386176444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39900&attempt_id=0907740d-46a1-422f-8537-f5db7b1ab4d2)

Attempted: gllvm

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v6ymck1b7kqi5zg17bmvjmqir6s882h4-gllvm-1.2.0-bin/bin
patching script interpreter paths in /nix/store/v6ymck1b7kqi5zg17bmvjmqir6s882h4-gllvm-1.2.0-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/gy546skxj4zw04ihc1zhgsvb9phrccs9-gllvm-1.2.0
/nix/store/gy546skxj4zw04ihc1zhgsvb9phrccs9-gllvm-1.2.0/share/go/src/github.com/SRI-CSL/gllvm/.travis/test.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -x"
/nix/store/gy546skxj4zw04ihc1zhgsvb9phrccs9-gllvm-1.2.0/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_gllvm.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/gy546skxj4zw04ihc1zhgsvb9phrccs9-gllvm-1.2.0/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_wllvm.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/v6ymck1b7kqi5zg17bmvjmqir6s882h4-gllvm-1.2.0-bin
```
