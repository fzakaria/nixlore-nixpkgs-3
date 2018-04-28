From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] quassel: 0.12.4 fix RCE & DOS
Date: Sat, 28 Apr 2018 09:53:15 +0000
Message-ID: <39645.c385160902@nixpkgs.nixlore.dev>
In-Reply-To: <39645@nixpkgs.nixlore.dev>
References: <39645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39645#issuecomment-385160902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39645&attempt_id=de51bdba-6162-4dfe-8363-29af8fcaebf6)

Attempted: quassel

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hjgs11kk0xssqwavqgs8isskyysw3ldb-quassel-kf5-0.12.4
shrinking /nix/store/hjgs11kk0xssqwavqgs8isskyysw3ldb-quassel-kf5-0.12.4/bin/.quassel-wrapped
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hjgs11kk0xssqwavqgs8isskyysw3ldb-quassel-kf5-0.12.4/bin
patching script interpreter paths in /nix/store/hjgs11kk0xssqwavqgs8isskyysw3ldb-quassel-kf5-0.12.4
/nix/store/hjgs11kk0xssqwavqgs8isskyysw3ldb-quassel-kf5-0.12.4/share/quassel/scripts/inxi: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/hjgs11kk0xssqwavqgs8isskyysw3ldb-quassel-kf5-0.12.4...
postPatchMkspecs
/nix/store/hjgs11kk0xssqwavqgs8isskyysw3ldb-quassel-kf5-0.12.4
```
