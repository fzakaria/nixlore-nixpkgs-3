From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome3 update
Date: Wed, 06 Jun 2018 10:51:14 +0000
Message-ID: <41556.c395026357@nixpkgs.nixlore.dev>
In-Reply-To: <41556@nixpkgs.nixlore.dev>
References: <41556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41556#issuecomment-395026357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41556&attempt_id=2844fe03-9da8-456e-8c4e-ebcce2efebc9)

Attempted: gnome3.epiphany, gnome3.gdm, gnome3.geocode-glib, gnome3.gnome-control-center, gnome3.gnome-disk-utility, gnome3.gnome-terminal, gnome3.libdazzle

Partial log (click to expand)
```
Wrapping program /nix/store/wx2licjndrj944dfzpqh8kyb2xgcbj01-gnome-control-center-3.28.2/libexec/cc-remote-login-helper
shrinking RPATHs of ELF executables and libraries in /nix/store/wx2licjndrj944dfzpqh8kyb2xgcbj01-gnome-control-center-3.28.2
shrinking /nix/store/wx2licjndrj944dfzpqh8kyb2xgcbj01-gnome-control-center-3.28.2/bin/.gnome-control-center-wrapped
shrinking /nix/store/wx2licjndrj944dfzpqh8kyb2xgcbj01-gnome-control-center-3.28.2/libexec/.cc-remote-login-helper-wrapped
shrinking /nix/store/wx2licjndrj944dfzpqh8kyb2xgcbj01-gnome-control-center-3.28.2/libexec/.gnome-control-center-search-provider-wrapped
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wx2licjndrj944dfzpqh8kyb2xgcbj01-gnome-control-center-3.28.2/libexec  /nix/store/wx2licjndrj944dfzpqh8kyb2xgcbj01-gnome-control-center-3.28.2/bin
patching script interpreter paths in /nix/store/wx2licjndrj944dfzpqh8kyb2xgcbj01-gnome-control-center-3.28.2
checking for references to /build in /nix/store/wx2licjndrj944dfzpqh8kyb2xgcbj01-gnome-control-center-3.28.2...
error: build of '/nix/store/xbanqw8kyy0akdd0q7wdnzp4sifyaxr2-gnome-terminal-3.28.2.drv' failed
```
