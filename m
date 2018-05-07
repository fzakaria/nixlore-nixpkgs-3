From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Modular setup hooks
Date: Mon, 07 May 2018 21:00:38 +0000
Message-ID: <40139.c387205053@nixpkgs.nixlore.dev>
In-Reply-To: <40139@nixpkgs.nixlore.dev>
References: <40139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40139#issuecomment-387205053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40139&attempt_id=56b29052-d935-4c66-8c82-fad67f204438)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/zic2s2k09xbp2vwc0z6xqh5gpsgqcsq2-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/zic2s2k09xbp2vwc0z6xqh5gpsgqcsq2-findutils-4.6.0/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/zic2s2k09xbp2vwc0z6xqh5gpsgqcsq2-findutils-4.6.0/libexec  /nix/store/zic2s2k09xbp2vwc0z6xqh5gpsgqcsq2-findutils-4.6.0/bin
checking for references to /build in /nix/store/zic2s2k09xbp2vwc0z6xqh5gpsgqcsq2-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/13xa2x7bsnbbh5fm29g596fl6ymqal0p-findutils-4.6.0-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/13xa2x7bsnbbh5fm29g596fl6ymqal0p-findutils-4.6.0-info...
building '/nix/store/cdv0qphnqinlmplf1p6hsg4rqlslximv-stdenv-linux.drv'...
/nix/store/wbkfacq1s26d6n7a9n0s073ifwbjd4i8-stdenv-linux
```
