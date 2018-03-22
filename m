From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: 2.2.2 -> 2.3.2
Date: Thu, 22 Mar 2018 15:44:29 +0000
Message-ID: <37628.c375354007@nixpkgs.nixlore.dev>
In-Reply-To: <37628@nixpkgs.nixlore.dev>
References: <37628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37628#issuecomment-375354007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37628&attempt_id=270bce0a-a3b4-4475-8467-0df26ccfe0f1)

Attempted: fflas-ffpack

Partial log (click to expand)
```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 fflas-ffpack.pc '/nix/store/10g4cklvbc5d7hkymlzbgnn7yw7mgdkp-fflas-ffpack-2.3.2/lib/pkgconfig'
make[2]: Leaving directory '/tmp/nix-build-fflas-ffpack-2.3.2.drv-0/source'
make[1]: Leaving directory '/tmp/nix-build-fflas-ffpack-2.3.2.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/10g4cklvbc5d7hkymlzbgnn7yw7mgdkp-fflas-ffpack-2.3.2
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/10g4cklvbc5d7hkymlzbgnn7yw7mgdkp-fflas-ffpack-2.3.2/lib  /nix/store/10g4cklvbc5d7hkymlzbgnn7yw7mgdkp-fflas-ffpack-2.3.2/bin
patching script interpreter paths in /nix/store/10g4cklvbc5d7hkymlzbgnn7yw7mgdkp-fflas-ffpack-2.3.2
/nix/store/10g4cklvbc5d7hkymlzbgnn7yw7mgdkp-fflas-ffpack-2.3.2/bin/fflas-ffpack-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-fflas-ffpack-2.3.2.drv-0 in /nix/store/10g4cklvbc5d7hkymlzbgnn7yw7mgdkp-fflas-ffpack-2.3.2...
```
