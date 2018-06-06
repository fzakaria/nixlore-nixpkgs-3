From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] ocamlPackages: use opaline instead of opam-installer
Date: Wed, 06 Jun 2018 16:17:18 +0000
Message-ID: <41591.c395127625@nixpkgs.nixlore.dev>
In-Reply-To: <41591@nixpkgs.nixlore.dev>
References: <41591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41591#issuecomment-395127625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41591&attempt_id=23f4fae5-580d-4201-91c1-068cc3a01947)

Attempted: jbuilder

Partial log (click to expand)
```
moving /nix/store/lc29f7aq7zs1i93xbhxjpvr5ani7gywp-jbuilder-1.0+beta20/man to /nix/store/lc29f7aq7zs1i93xbhxjpvr5ani7gywp-jbuilder-1.0+beta20/share/man
moving /nix/store/lc29f7aq7zs1i93xbhxjpvr5ani7gywp-jbuilder-1.0+beta20/doc to /nix/store/lc29f7aq7zs1i93xbhxjpvr5ani7gywp-jbuilder-1.0+beta20/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/lc29f7aq7zs1i93xbhxjpvr5ani7gywp-jbuilder-1.0+beta20
shrinking /nix/store/lc29f7aq7zs1i93xbhxjpvr5ani7gywp-jbuilder-1.0+beta20/bin/jbuilder
gzipping man pages under /nix/store/lc29f7aq7zs1i93xbhxjpvr5ani7gywp-jbuilder-1.0+beta20/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lc29f7aq7zs1i93xbhxjpvr5ani7gywp-jbuilder-1.0+beta20/lib  /nix/store/lc29f7aq7zs1i93xbhxjpvr5ani7gywp-jbuilder-1.0+beta20/bin
patching script interpreter paths in /nix/store/lc29f7aq7zs1i93xbhxjpvr5ani7gywp-jbuilder-1.0+beta20
checking for references to /build in /nix/store/lc29f7aq7zs1i93xbhxjpvr5ani7gywp-jbuilder-1.0+beta20...
/nix/store/lc29f7aq7zs1i93xbhxjpvr5ani7gywp-jbuilder-1.0+beta20
```
