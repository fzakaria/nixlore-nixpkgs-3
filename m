From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep: 0.4.1 -> 0.5.0
Date: Thu, 26 Jul 2018 09:08:33 +0000
Message-ID: <44113.c408030963@nixpkgs.nixlore.dev>
In-Reply-To: <44113@nixpkgs.nixlore.dev>
References: <44113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44113#issuecomment-408030963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44113&attempt_id=e97e2295-05d7-4dc8-bd6d-8777d488c3bc)

Attempted: dep

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ycdcv2m0apfmwf0yv11lar2dm157z543-dep-0.5.0-bin
shrinking /nix/store/ycdcv2m0apfmwf0yv11lar2dm157z543-dep-0.5.0-bin/bin/dep
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ycdcv2m0apfmwf0yv11lar2dm157z543-dep-0.5.0-bin/bin
patching script interpreter paths in /nix/store/ycdcv2m0apfmwf0yv11lar2dm157z543-dep-0.5.0-bin
checking for references to /build in /nix/store/ycdcv2m0apfmwf0yv11lar2dm157z543-dep-0.5.0-bin...
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
/nix/store/ycdcv2m0apfmwf0yv11lar2dm157z543-dep-0.5.0-bin
```
