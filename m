From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome3 update
Date: Wed, 06 Jun 2018 10:09:55 +0000
Message-ID: <41556.c395017803@nixpkgs.nixlore.dev>
In-Reply-To: <41556@nixpkgs.nixlore.dev>
References: <41556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41556#issuecomment-395017803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41556&attempt_id=49706be4-c70c-479b-a3da-9fa49dabaf94)

Attempted: gnome3.epiphany, gnome3.gdm, gnome3.geocode-glib, gnome3.gnome-control-center, gnome3.gnome-disk-utility, gnome3.gnome-terminal, gnome3.libdazzle

Partial log (click to expand)
```
Wrapping program /nix/store/jjjbnx3q2bmq804j7ajwxck3py58z65r-gnome-control-center-3.28.2/libexec/gnome-control-center-search-provider
shrinking RPATHs of ELF executables and libraries in /nix/store/jjjbnx3q2bmq804j7ajwxck3py58z65r-gnome-control-center-3.28.2
shrinking /nix/store/jjjbnx3q2bmq804j7ajwxck3py58z65r-gnome-control-center-3.28.2/libexec/.cc-remote-login-helper-wrapped
shrinking /nix/store/jjjbnx3q2bmq804j7ajwxck3py58z65r-gnome-control-center-3.28.2/libexec/.gnome-control-center-search-provider-wrapped
shrinking /nix/store/jjjbnx3q2bmq804j7ajwxck3py58z65r-gnome-control-center-3.28.2/bin/.gnome-control-center-wrapped
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jjjbnx3q2bmq804j7ajwxck3py58z65r-gnome-control-center-3.28.2/libexec  /nix/store/jjjbnx3q2bmq804j7ajwxck3py58z65r-gnome-control-center-3.28.2/bin
patching script interpreter paths in /nix/store/jjjbnx3q2bmq804j7ajwxck3py58z65r-gnome-control-center-3.28.2
checking for references to /build in /nix/store/jjjbnx3q2bmq804j7ajwxck3py58z65r-gnome-control-center-3.28.2...
error: build of '/nix/store/yjz2s24ddiij003p6jffkzsxdbn5izs0-gnome-terminal-3.28.2.drv' failed
```
