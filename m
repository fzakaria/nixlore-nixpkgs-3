From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.vinagre: fix build
Date: Mon, 04 Jun 2018 14:44:46 +0000
Message-ID: <41449.c394380314@nixpkgs.nixlore.dev>
In-Reply-To: <41449@nixpkgs.nixlore.dev>
References: <41449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41449#issuecomment-394380314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41449&attempt_id=dafa4831-f21a-48bf-a937-c3cb38d96854)

Attempted: gnome3.vinagre

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vxc0lsmlinqmrwsnfkxh5s6qnnar3zz4-vinagre-3.22.0
shrinking /nix/store/vxc0lsmlinqmrwsnfkxh5s6qnnar3zz4-vinagre-3.22.0/bin/.vinagre-wrapped
gzipping man pages under /nix/store/vxc0lsmlinqmrwsnfkxh5s6qnnar3zz4-vinagre-3.22.0/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vxc0lsmlinqmrwsnfkxh5s6qnnar3zz4-vinagre-3.22.0/bin
patching script interpreter paths in /nix/store/vxc0lsmlinqmrwsnfkxh5s6qnnar3zz4-vinagre-3.22.0
checking for references to /build in /nix/store/vxc0lsmlinqmrwsnfkxh5s6qnnar3zz4-vinagre-3.22.0...
/nix/store/vxc0lsmlinqmrwsnfkxh5s6qnnar3zz4-vinagre-3.22.0
```
