From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Wed, 25 Apr 2018 06:33:39 +0000
Message-ID: <39464.c384175513@nixpkgs.nixlore.dev>
In-Reply-To: <39464@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#issuecomment-384175513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39464&attempt_id=40bf8e3a-17f5-4a11-9d6d-7fab2de783b4)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/l380pczq5y1l4rbairiq8x3s6cfc3php-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/l380pczq5y1l4rbairiq8x3s6cfc3php-findutils-4.6.0/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/l380pczq5y1l4rbairiq8x3s6cfc3php-findutils-4.6.0/libexec  /nix/store/l380pczq5y1l4rbairiq8x3s6cfc3php-findutils-4.6.0/bin
checking for references to /build in /nix/store/l380pczq5y1l4rbairiq8x3s6cfc3php-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/5ikaxdddw47vpxfc766g0gydhqc9d2p6-findutils-4.6.0-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/5ikaxdddw47vpxfc766g0gydhqc9d2p6-findutils-4.6.0-info...
building '/nix/store/hs5i64d6gq40l2fwlcwvwwbd504jqfaw-stdenv-linux.drv'...
/nix/store/y8yzlxjada4rh72wb9ggiibaqqh0b5qv-stdenv-linux
```
