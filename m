From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {g,w}llvm: 1.2.0 -> 1.2.1
Date: Fri, 18 May 2018 18:12:48 +0000
Message-ID: <40733.c390289161@nixpkgs.nixlore.dev>
In-Reply-To: <40733@nixpkgs.nixlore.dev>
References: <40733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40733#issuecomment-390289161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40733&attempt_id=6831e537-460c-44a4-b30c-c638803488ec)

Attempted: gllvm, wllvm

Partial log (click to expand)
```
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/5154z5xh08jyd7fxz5s1jp526nhwr2ww-gllvm-1.2.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5154z5xh08jyd7fxz5s1jp526nhwr2ww-gllvm-1.2.1
/nix/store/5154z5xh08jyd7fxz5s1jp526nhwr2ww-gllvm-1.2.1/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_gllvm_git.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/5154z5xh08jyd7fxz5s1jp526nhwr2ww-gllvm-1.2.1/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_wllvm_git.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/5154z5xh08jyd7fxz5s1jp526nhwr2ww-gllvm-1.2.1/share/go/src/github.com/SRI-CSL/gllvm/.travis/test.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -x"
checking for references to /build in /nix/store/5154z5xh08jyd7fxz5s1jp526nhwr2ww-gllvm-1.2.1...
/nix/store/3ycvk02ljya5q4ky2wlvgbkh2xw0wpib-gllvm-1.2.1-bin
/nix/store/jw8kpc929hc943plkr26kx2xzrrn9mrn-wllvm-1.2.1
```
