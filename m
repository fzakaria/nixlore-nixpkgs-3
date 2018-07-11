From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: 2.2.1 -> 2.3.0
Date: Wed, 11 Jul 2018 09:35:36 +0000
Message-ID: <43329.c404107659@nixpkgs.nixlore.dev>
In-Reply-To: <43329@nixpkgs.nixlore.dev>
References: <43329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43329#issuecomment-404107659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43329&attempt_id=203b569a-7dd0-4c55-a8b2-8cc71d309426)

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
checking for references to /build in /nix/store/7g5zglilwbs69mr54cf9c76751f9cikl-olm-2.3.0...
/nix/store/7g5zglilwbs69mr54cf9c76751f9cikl-olm-2.3.0
```
