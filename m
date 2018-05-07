From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean: 3.3.0 -> 3.4.1
Date: Mon, 07 May 2018 09:42:27 +0000
Message-ID: <40093.c387014144@nixpkgs.nixlore.dev>
In-Reply-To: <40093@nixpkgs.nixlore.dev>
References: <40093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40093#issuecomment-387014144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40093&attempt_id=750f16fb-4abf-4f8f-99ef-ae350af977ba)

Attempted: lean

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kdbjdracd2m6fv18k9kc5bcmr0p60glx-lean-3.4.1
shrinking /nix/store/kdbjdracd2m6fv18k9kc5bcmr0p60glx-lean-3.4.1/bin/lean
shrinking /nix/store/kdbjdracd2m6fv18k9kc5bcmr0p60glx-lean-3.4.1/bin/leanchecker
shrinking /nix/store/kdbjdracd2m6fv18k9kc5bcmr0p60glx-lean-3.4.1/lib/libleanshared.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kdbjdracd2m6fv18k9kc5bcmr0p60glx-lean-3.4.1/lib  /nix/store/kdbjdracd2m6fv18k9kc5bcmr0p60glx-lean-3.4.1/bin
patching script interpreter paths in /nix/store/kdbjdracd2m6fv18k9kc5bcmr0p60glx-lean-3.4.1
/nix/store/kdbjdracd2m6fv18k9kc5bcmr0p60glx-lean-3.4.1/bin/leanpkg: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/kdbjdracd2m6fv18k9kc5bcmr0p60glx-lean-3.4.1...
```
