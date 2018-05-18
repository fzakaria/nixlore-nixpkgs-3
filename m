From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {g,w}llvm: 1.2.0 -> 1.2.1
Date: Fri, 18 May 2018 18:00:10 +0000
Message-ID: <40733.c390285613@nixpkgs.nixlore.dev>
In-Reply-To: <40733@nixpkgs.nixlore.dev>
References: <40733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40733#issuecomment-390285613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40733&attempt_id=ed6ff566-1bc2-4416-b520-7c5e82fd0d7c)

Attempted: gllvm, wllvm

Partial log (click to expand)
```
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1xfzfjf9z29yjy87gq73qkl3ww7d8f5h-gllvm-1.2.1-bin/bin
patching script interpreter paths in /nix/store/1xfzfjf9z29yjy87gq73qkl3ww7d8f5h-gllvm-1.2.1-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ldq3f7ccvkjhw6nxixi7n4g1x523wqff-gllvm-1.2.1
/nix/store/ldq3f7ccvkjhw6nxixi7n4g1x523wqff-gllvm-1.2.1/share/go/src/github.com/SRI-CSL/gllvm/.travis/test.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -x"
/nix/store/ldq3f7ccvkjhw6nxixi7n4g1x523wqff-gllvm-1.2.1/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_gllvm_git.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/ldq3f7ccvkjhw6nxixi7n4g1x523wqff-gllvm-1.2.1/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_wllvm_git.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/1xfzfjf9z29yjy87gq73qkl3ww7d8f5h-gllvm-1.2.1-bin
/nix/store/1dy0imn087yaj5z448bfjvnc66nqps1x-wllvm-1.2.1
```
