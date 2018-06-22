From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.merlin: 3.0.5 -> 3.1.0
Date: Fri, 22 Jun 2018 20:17:41 +0000
Message-ID: <42386.c399569873@nixpkgs.nixlore.dev>
In-Reply-To: <42386@nixpkgs.nixlore.dev>
References: <42386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42386#issuecomment-399569873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42386&attempt_id=ac56b3d2-f95c-4d94-8607-8d1d061cd382)

Attempted: ocamlPackages.merlin

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/70hqg49gfm6lkp7vmv1pbq37inx7rqm7-merlin-3.1.0
shrinking /nix/store/70hqg49gfm6lkp7vmv1pbq37inx7rqm7-merlin-3.1.0/bin/ocamlmerlin-server
shrinking /nix/store/70hqg49gfm6lkp7vmv1pbq37inx7rqm7-merlin-3.1.0/bin/ocamlmerlin
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/70hqg49gfm6lkp7vmv1pbq37inx7rqm7-merlin-3.1.0/bin
patching script interpreter paths in /nix/store/70hqg49gfm6lkp7vmv1pbq37inx7rqm7-merlin-3.1.0
checking for references to /build in /nix/store/70hqg49gfm6lkp7vmv1pbq37inx7rqm7-merlin-3.1.0...
/nix/store/70hqg49gfm6lkp7vmv1pbq37inx7rqm7-merlin-3.1.0
```
