From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: 0.2.8 -> 0.2.9
Date: Fri, 24 Aug 2018 07:36:49 +0000
Message-ID: <45553.c415678268@nixpkgs.nixlore.dev>
In-Reply-To: <45553@nixpkgs.nixlore.dev>
References: <45553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45553#issuecomment-415678268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45553&attempt_id=39fc8dbd-c0c6-407e-bf24-378049cb4c71)

Attempted: neovim-qt

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ph2azkii7mzzhj8r53qj3ngpqhz7wq0j-neovim-qt-0.2.9
shrinking /nix/store/ph2azkii7mzzhj8r53qj3ngpqhz7wq0j-neovim-qt-0.2.9/bin/.nvim-qt-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ph2azkii7mzzhj8r53qj3ngpqhz7wq0j-neovim-qt-0.2.9/bin
patching script interpreter paths in /nix/store/ph2azkii7mzzhj8r53qj3ngpqhz7wq0j-neovim-qt-0.2.9
checking for references to /build in /nix/store/ph2azkii7mzzhj8r53qj3ngpqhz7wq0j-neovim-qt-0.2.9...
postPatchMkspecs
/nix/store/ph2azkii7mzzhj8r53qj3ngpqhz7wq0j-neovim-qt-0.2.9
```
