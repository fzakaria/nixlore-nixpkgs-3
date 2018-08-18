From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Sat, 18 Aug 2018 11:57:59 +0000
Message-ID: <45299.c414052957@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-414052957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45299&attempt_id=dd0879be-b43f-42fe-a9f2-582547265a1b)

Attempted: gf2x

Partial log (click to expand)
```
make[2]: Leaving directory '/build/gf2x-1.2/tests'
make[1]: Leaving directory '/build/gf2x-1.2/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dwy361jcqkw4syyzyrqbfgwhjs16yvda-gf2x-1.2
shrinking /nix/store/dwy361jcqkw4syyzyrqbfgwhjs16yvda-gf2x-1.2/lib/libgf2x.so.1.0.2
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dwy361jcqkw4syyzyrqbfgwhjs16yvda-gf2x-1.2/lib
patching script interpreter paths in /nix/store/dwy361jcqkw4syyzyrqbfgwhjs16yvda-gf2x-1.2
checking for references to /build in /nix/store/dwy361jcqkw4syyzyrqbfgwhjs16yvda-gf2x-1.2...
/nix/store/dwy361jcqkw4syyzyrqbfgwhjs16yvda-gf2x-1.2
```
