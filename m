From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: remove patch that's no longer needed (PR merged)
Date: Thu, 07 Jun 2018 17:58:42 +0000
Message-ID: <41639.c395510696@nixpkgs.nixlore.dev>
In-Reply-To: <41639@nixpkgs.nixlore.dev>
References: <41639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41639#issuecomment-395510696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41639&attempt_id=bbc21e4f-09a0-4650-ad74-bbd53483d639)

Attempted: openblas

Partial log (click to expand)
```
Install OK!
make[1]: Leaving directory '/build/OpenBLAS-0.3.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xb80dyv31df6fx8mdcxkivsh9m1kq8fh-openblas-0.3.0
shrinking /nix/store/xb80dyv31df6fx8mdcxkivsh9m1kq8fh-openblas-0.3.0/lib/libopenblas_armv8p-r0.3.0.dev.so
strip is /nix/store/3ki967c3ij4zi1q9ycc3g1vfwr608nrb-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xb80dyv31df6fx8mdcxkivsh9m1kq8fh-openblas-0.3.0/lib  /nix/store/xb80dyv31df6fx8mdcxkivsh9m1kq8fh-openblas-0.3.0/bin
patching script interpreter paths in /nix/store/xb80dyv31df6fx8mdcxkivsh9m1kq8fh-openblas-0.3.0
checking for references to /build in /nix/store/xb80dyv31df6fx8mdcxkivsh9m1kq8fh-openblas-0.3.0...
/nix/store/xb80dyv31df6fx8mdcxkivsh9m1kq8fh-openblas-0.3.0
```
