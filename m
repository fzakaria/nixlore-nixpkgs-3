From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Tue, 03 Jul 2018 19:26:50 +0000
Message-ID: <42932.c402267445@nixpkgs.nixlore.dev>
In-Reply-To: <42932@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#issuecomment-402267445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42932&attempt_id=f287d34f-463a-4c64-ab64-278d552c389c)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/yyiwyn15rh34nrs1m454i6ix4sm31x8q-cmake-3.11.2/bin/cmake
shrinking /nix/store/yyiwyn15rh34nrs1m454i6ix4sm31x8q-cmake-3.11.2/bin/ctest
shrinking /nix/store/yyiwyn15rh34nrs1m454i6ix4sm31x8q-cmake-3.11.2/bin/cpack
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yyiwyn15rh34nrs1m454i6ix4sm31x8q-cmake-3.11.2/bin
patching script interpreter paths in /nix/store/yyiwyn15rh34nrs1m454i6ix4sm31x8q-cmake-3.11.2
/nix/store/yyiwyn15rh34nrs1m454i6ix4sm31x8q-cmake-3.11.2/share/cmake-3.11/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/yyiwyn15rh34nrs1m454i6ix4sm31x8q-cmake-3.11.2/share/cmake-3.11/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/yyiwyn15rh34nrs1m454i6ix4sm31x8q-cmake-3.11.2/share/cmake-3.11/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/yyiwyn15rh34nrs1m454i6ix4sm31x8q-cmake-3.11.2...
```
