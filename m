From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.14 -> 1.2.15
Date: Mon, 26 Mar 2018 01:05:26 +0000
Message-ID: <37823.c376019303@nixpkgs.nixlore.dev>
In-Reply-To: <37823@nixpkgs.nixlore.dev>
References: <37823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37823#issuecomment-376019303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37823&attempt_id=a0ac89c5-010b-4f36-acc4-add1443b64c5)

Attempted: librelp

Partial log (click to expand)
```
make[2]: Leaving directory '/build/librelp-1.2.15'
make[1]: Leaving directory '/build/librelp-1.2.15'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9r7rbh7mmf7080mf6pd04vn89g1iik51-librelp-1.2.15
shrinking /nix/store/9r7rbh7mmf7080mf6pd04vn89g1iik51-librelp-1.2.15/lib/librelp.so.0.3.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9r7rbh7mmf7080mf6pd04vn89g1iik51-librelp-1.2.15/lib
patching script interpreter paths in /nix/store/9r7rbh7mmf7080mf6pd04vn89g1iik51-librelp-1.2.15
checking for references to /build in /nix/store/9r7rbh7mmf7080mf6pd04vn89g1iik51-librelp-1.2.15...
/nix/store/9r7rbh7mmf7080mf6pd04vn89g1iik51-librelp-1.2.15
```
