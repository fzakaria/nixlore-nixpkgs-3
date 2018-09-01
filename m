From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libircclient: 1.9 -> 1.10
Date: Sat, 01 Sep 2018 21:29:40 +0000
Message-ID: <45821.c417888251@nixpkgs.nixlore.dev>
In-Reply-To: <45821@nixpkgs.nixlore.dev>
References: <45821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45821#issuecomment-417888251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45821&attempt_id=713a7eac-bdf9-44e0-bf3a-9ac5f088712d)

Attempted: libircclient

Partial log (click to expand)
```
shrinking /nix/store/nvbhqm21f1gixr41fj62nyd9n7l8x9p0-libircclient-1.10/lib/libircclient.so.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nvbhqm21f1gixr41fj62nyd9n7l8x9p0-libircclient-1.10/lib
patching script interpreter paths in /nix/store/nvbhqm21f1gixr41fj62nyd9n7l8x9p0-libircclient-1.10
checking for references to /build in /nix/store/nvbhqm21f1gixr41fj62nyd9n7l8x9p0-libircclient-1.10...
shrinking RPATHs of ELF executables and libraries in /nix/store/z2wg3r5h03jmmf9h2a1d13q8cxzqrbw7-libircclient-1.10-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z2wg3r5h03jmmf9h2a1d13q8cxzqrbw7-libircclient-1.10-dev
checking for references to /build in /nix/store/z2wg3r5h03jmmf9h2a1d13q8cxzqrbw7-libircclient-1.10-dev...
/nix/store/nvbhqm21f1gixr41fj62nyd9n7l8x9p0-libircclient-1.10
```
