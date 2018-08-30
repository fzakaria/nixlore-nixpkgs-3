From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 1.0.3 -> 1.1
Date: Thu, 30 Aug 2018 18:15:01 +0000
Message-ID: <45800.c417416917@nixpkgs.nixlore.dev>
In-Reply-To: <45800@nixpkgs.nixlore.dev>
References: <45800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45800#issuecomment-417416917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45800&attempt_id=10c8c0c0-c6f5-4d90-add3-eb7ebf56c2f4)

Attempted: re2c

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/re2c'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xaxbbb0h9qggj9vg3dkjdi3lb167f3af-re2c-1.1
shrinking /nix/store/xaxbbb0h9qggj9vg3dkjdi3lb167f3af-re2c-1.1/bin/re2c
gzipping man pages under /nix/store/xaxbbb0h9qggj9vg3dkjdi3lb167f3af-re2c-1.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xaxbbb0h9qggj9vg3dkjdi3lb167f3af-re2c-1.1/bin
patching script interpreter paths in /nix/store/xaxbbb0h9qggj9vg3dkjdi3lb167f3af-re2c-1.1
checking for references to /build in /nix/store/xaxbbb0h9qggj9vg3dkjdi3lb167f3af-re2c-1.1...
/nix/store/xaxbbb0h9qggj9vg3dkjdi3lb167f3af-re2c-1.1
```
