From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.batteries: 2.8.0 -> 2.9.0
Date: Thu, 13 Sep 2018 05:50:41 +0000
Message-ID: <46532.c420891559@nixpkgs.nixlore.dev>
In-Reply-To: <46532@nixpkgs.nixlore.dev>
References: <46532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46532#issuecomment-420891559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46532&attempt_id=2dcd2aa0-d1e1-4f78-bcf1-aee6632dbfec)

Attempted: fstar, satysfi

Partial log (click to expand)
```
make: Leaving directory '/build/source/src/ocaml-output'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/60hfqg9z2dffb8x0xgvfnhaw948lgmah-fstar-0.9.6.0
shrinking /nix/store/60hfqg9z2dffb8x0xgvfnhaw948lgmah-fstar-0.9.6.0/bin/.fstar.exe-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/60hfqg9z2dffb8x0xgvfnhaw948lgmah-fstar-0.9.6.0/lib  /nix/store/60hfqg9z2dffb8x0xgvfnhaw948lgmah-fstar-0.9.6.0/bin
patching script interpreter paths in /nix/store/60hfqg9z2dffb8x0xgvfnhaw948lgmah-fstar-0.9.6.0
checking for references to /build in /nix/store/60hfqg9z2dffb8x0xgvfnhaw948lgmah-fstar-0.9.6.0...
/nix/store/60hfqg9z2dffb8x0xgvfnhaw948lgmah-fstar-0.9.6.0
/nix/store/9n6n0mh1gvg2gyaabw7l5hkgpjkbj7wy-satysfi-2018-03-07
```
