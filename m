From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upx: 3.94 -> 3.95
Date: Mon, 27 Aug 2018 18:08:15 +0000
Message-ID: <45678.c416315821@nixpkgs.nixlore.dev>
In-Reply-To: <45678@nixpkgs.nixlore.dev>
References: <45678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45678#issuecomment-416315821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45678&attempt_id=a1007c47-3d97-447e-aed6-48a0abdaec1c)

Attempted: upx

Partial log (click to expand)
```
make: Leaving directory '/build/upx-3.95-src/src'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3cp0i89bss4cs7bfrj6g5fmqfmvdhb9i-upx-3.95
shrinking /nix/store/3cp0i89bss4cs7bfrj6g5fmqfmvdhb9i-upx-3.95/bin/upx
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3cp0i89bss4cs7bfrj6g5fmqfmvdhb9i-upx-3.95/bin
patching script interpreter paths in /nix/store/3cp0i89bss4cs7bfrj6g5fmqfmvdhb9i-upx-3.95
checking for references to /build in /nix/store/3cp0i89bss4cs7bfrj6g5fmqfmvdhb9i-upx-3.95...
/nix/store/3cp0i89bss4cs7bfrj6g5fmqfmvdhb9i-upx-3.95
```
