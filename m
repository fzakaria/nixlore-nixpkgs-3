From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: 2.2.1 -> 2.3.0
Date: Wed, 11 Jul 2018 08:50:57 +0000
Message-ID: <43329.c404094293@nixpkgs.nixlore.dev>
In-Reply-To: <43329@nixpkgs.nixlore.dev>
References: <43329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43329#issuecomment-404094293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43329&attempt_id=3014ead4-1630-424f-a0cb-d2e987ca2f92)

Attempted: olm

Partial log (click to expand)
```
ln -s libolm.so.2.3.0 /nix/store/7g5zglilwbs69mr54cf9c76751f9cikl-olm-2.3.0/lib/libolm.so.2
ln -s libolm.so.2.3.0 /nix/store/7g5zglilwbs69mr54cf9c76751f9cikl-olm-2.3.0/lib/libolm.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7g5zglilwbs69mr54cf9c76751f9cikl-olm-2.3.0
shrinking /nix/store/7g5zglilwbs69mr54cf9c76751f9cikl-olm-2.3.0/lib/libolm.so.2.3.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7g5zglilwbs69mr54cf9c76751f9cikl-olm-2.3.0/lib 
patching script interpreter paths in /nix/store/7g5zglilwbs69mr54cf9c76751f9cikl-olm-2.3.0
checking for references to /tmp/nix-build-olm-2.3.0.drv-0 in /nix/store/7g5zglilwbs69mr54cf9c76751f9cikl-olm-2.3.0...
/nix/store/7g5zglilwbs69mr54cf9c76751f9cikl-olm-2.3.0
```
