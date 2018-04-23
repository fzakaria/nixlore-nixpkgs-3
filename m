From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: 2.2.2 -> 2.3.2
Date: Mon, 23 Apr 2018 17:04:12 +0000
Message-ID: <36437.c383648974@nixpkgs.nixlore.dev>
In-Reply-To: <36437@nixpkgs.nixlore.dev>
References: <36437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36437#issuecomment-383648974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36437&attempt_id=0043c135-a3f4-458b-bebc-a9508bf1949a)

Attempted: fflas-ffpack

Partial log (click to expand)
```
 /nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install -c -m 644 fflas-ffpack.pc '/nix/store/arl8bgjkm35fxpcy1wq7rdgqmsb247qc-fflas-ffpack-2.3.2/lib/pkgconfig'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/arl8bgjkm35fxpcy1wq7rdgqmsb247qc-fflas-ffpack-2.3.2
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/arl8bgjkm35fxpcy1wq7rdgqmsb247qc-fflas-ffpack-2.3.2/lib  /nix/store/arl8bgjkm35fxpcy1wq7rdgqmsb247qc-fflas-ffpack-2.3.2/bin
patching script interpreter paths in /nix/store/arl8bgjkm35fxpcy1wq7rdgqmsb247qc-fflas-ffpack-2.3.2
/nix/store/arl8bgjkm35fxpcy1wq7rdgqmsb247qc-fflas-ffpack-2.3.2/bin/fflas-ffpack-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/arl8bgjkm35fxpcy1wq7rdgqmsb247qc-fflas-ffpack-2.3.2...
```
