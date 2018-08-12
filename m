From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: linux: inherit texinfo in stage4 instead of the final stdenv
Date: Sun, 12 Aug 2018 12:44:38 +0000
Message-ID: <44932.c412340434@nixpkgs.nixlore.dev>
In-Reply-To: <44932@nixpkgs.nixlore.dev>
References: <44932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44932#issuecomment-412340434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44932&attempt_id=1201d381-58c8-4ffc-8cef-f927523afbdc)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/rwzkmvqm5y3d1028pcwmgf42gxgbhav9-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/rwzkmvqm5y3d1028pcwmgf42gxgbhav9-findutils-4.6.0/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/rwzkmvqm5y3d1028pcwmgf42gxgbhav9-findutils-4.6.0/libexec  /nix/store/rwzkmvqm5y3d1028pcwmgf42gxgbhav9-findutils-4.6.0/bin
checking for references to /build in /nix/store/rwzkmvqm5y3d1028pcwmgf42gxgbhav9-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/qz39m4fxa30x36zv3mp0ka6qh9s0xjr3-findutils-4.6.0-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/qz39m4fxa30x36zv3mp0ka6qh9s0xjr3-findutils-4.6.0-info...
building '/nix/store/h2nq8mcgyjlhv43xsymmjjrp33wpxydk-stdenv-linux.drv'...
/nix/store/w17lnzqv4jyq2yz60pfv5f5ksb84i1pg-stdenv-linux
```
