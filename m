From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpc: 0.30 -> 0.31
Date: Thu, 20 Sep 2018 15:22:16 +0000
Message-ID: <46993.c423224677@nixpkgs.nixlore.dev>
In-Reply-To: <46993@nixpkgs.nixlore.dev>
References: <46993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46993#issuecomment-423224677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46993&attempt_id=1e7e93a5-2a36-47c0-9ff0-ff19b22c1fd7)

Attempted: ncmpc

Partial log (click to expand)
```
Installing /private/tmp/nix-build-ncmpc-0.31.drv-0/source/doc/config.sample to /nix/store/phix0ymv48iyx0cl12iy54lc7mvjk713-ncmpc-0.31/share/doc/ncmpc
Installing /private/tmp/nix-build-ncmpc-0.31.drv-0/source/doc/keys.sample to /nix/store/phix0ymv48iyx0cl12iy54lc7mvjk713-ncmpc-0.31/share/doc/ncmpc
Installing /private/tmp/nix-build-ncmpc-0.31.drv-0/source/doc/ncmpc.lirc to /nix/store/phix0ymv48iyx0cl12iy54lc7mvjk713-ncmpc-0.31/share/doc/ncmpc
Running custom install script '/nix/store/dlswl7xjvh3bsfydygqzi2n0f82p5d9p-python3-3.6.6/bin/python3.6m /nix/store/4i70kgrjv7rfxrwlkxp0n110sh3yrhls-meson-0.46.1/bin/meson --internal gettext install --subdir=po --localedir=share/locale --pkgname=ncmpc'
glibPreFixupPhase
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/phix0ymv48iyx0cl12iy54lc7mvjk713-ncmpc-0.31/bin
patching script interpreter paths in /nix/store/phix0ymv48iyx0cl12iy54lc7mvjk713-ncmpc-0.31
/nix/store/phix0ymv48iyx0cl12iy54lc7mvjk713-ncmpc-0.31
```
