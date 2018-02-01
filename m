From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grv: init at 0.1.0
Date: Thu, 01 Feb 2018 01:20:27 +0000
Message-ID: <34481.c362126801@nixpkgs.nixlore.dev>
In-Reply-To: <34481@nixpkgs.nixlore.dev>
References: <34481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34481#issuecomment-362126801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34481&attempt_id=none)

Partial log (click to expand)
```
shrinking /nix/store/z0krrc58mwrahn95amzysbp19mwvyhmk-grv-0.1.0-bin/bin/grv
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z0krrc58mwrahn95amzysbp19mwvyhmk-grv-0.1.0-bin/bin
patching script interpreter paths in /nix/store/z0krrc58mwrahn95amzysbp19mwvyhmk-grv-0.1.0-bin
checking for references to /build in /nix/store/z0krrc58mwrahn95amzysbp19mwvyhmk-grv-0.1.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/az3mlg86y1693bdrgc010m8dk96340gi-grv-0.1.0
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/az3mlg86y1693bdrgc010m8dk96340gi-grv-0.1.0
checking for references to /build in /nix/store/az3mlg86y1693bdrgc010m8dk96340gi-grv-0.1.0...
/nix/store/z0krrc58mwrahn95amzysbp19mwvyhmk-grv-0.1.0-bin
```
