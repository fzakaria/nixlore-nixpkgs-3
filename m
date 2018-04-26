From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 16:19:37 +0000
Message-ID: <39464.c384702166@nixpkgs.nixlore.dev>
In-Reply-To: <39464@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#issuecomment-384702166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39464&attempt_id=b30c968d-b8b5-483b-b28b-076f35950c4e)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/c55hcpkrf5xh3ghqwk0sq1704qgf8mnd-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/c55hcpkrf5xh3ghqwk0sq1704qgf8mnd-findutils-4.6.0/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/c55hcpkrf5xh3ghqwk0sq1704qgf8mnd-findutils-4.6.0/libexec  /nix/store/c55hcpkrf5xh3ghqwk0sq1704qgf8mnd-findutils-4.6.0/bin
checking for references to /build in /nix/store/c55hcpkrf5xh3ghqwk0sq1704qgf8mnd-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/lwhk1sbawiw4df9y657l650j58qbgl3l-findutils-4.6.0-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/lwhk1sbawiw4df9y657l650j58qbgl3l-findutils-4.6.0-info...
building '/nix/store/pg7629bbv8h9nr3ygy3ysi3v2d6770i7-stdenv-linux.drv'...
/nix/store/l6gqww4gk0g72ah025pvgzj8xj4h75ia-stdenv-linux
```
