From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gllvm: 2018-04-28 -> 1.2.0
Date: Thu, 03 May 2018 01:09:17 +0000
Message-ID: <39900.c386166814@nixpkgs.nixlore.dev>
In-Reply-To: <39900@nixpkgs.nixlore.dev>
References: <39900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39900#issuecomment-386166814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39900&attempt_id=6bc53dd2-bcf4-4e42-b5a9-b36056cbab37)

Attempted: gllvm

Partial log (click to expand)
```
cannot find section .dynamic
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/9pp20bqn0dk7zjnwlsxcx3dihy5hjpkf-gllvm-1.2.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9pp20bqn0dk7zjnwlsxcx3dihy5hjpkf-gllvm-1.2.0
/nix/store/9pp20bqn0dk7zjnwlsxcx3dihy5hjpkf-gllvm-1.2.0/share/go/src/github.com/SRI-CSL/gllvm/.travis/test.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -x"
/nix/store/9pp20bqn0dk7zjnwlsxcx3dihy5hjpkf-gllvm-1.2.0/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_gllvm.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/9pp20bqn0dk7zjnwlsxcx3dihy5hjpkf-gllvm-1.2.0/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_wllvm.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/9pp20bqn0dk7zjnwlsxcx3dihy5hjpkf-gllvm-1.2.0...
/nix/store/ibdbgnxxlsjb9xafg4bz9qlfyhwi8j6c-gllvm-1.2.0-bin
```
