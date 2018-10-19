From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mass rebuild complicated cleanups
Date: Fri, 19 Oct 2018 19:19:34 +0000
Message-ID: <48721.c431470469@nixpkgs.nixlore.dev>
In-Reply-To: <48721@nixpkgs.nixlore.dev>
References: <48721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48721#issuecomment-431470469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48721&attempt_id=a7c468e7-a38f-4c3e-ac61-89bd2c423c9f)

Attempted: llvm_5, stdenv

Partial log (click to expand)
```
/nix/store/26wnsb2s0p7n0dbm6l3q28qd3nwmzjdi-llvm-5.0.2-python/share/opt-viewer/opt-viewer.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python2.7"
/nix/store/26wnsb2s0p7n0dbm6l3q28qd3nwmzjdi-llvm-5.0.2-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python2.7"
/nix/store/26wnsb2s0p7n0dbm6l3q28qd3nwmzjdi-llvm-5.0.2-python/share/opt-viewer/opt-diff.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/26wnsb2s0p7n0dbm6l3q28qd3nwmzjdi-llvm-5.0.2-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/1zmm9vy864psdnmxmv75nbmd8w9dx9sh-llvm-5.0.2-lib
shrinking /nix/store/1zmm9vy864psdnmxmv75nbmd8w9dx9sh-llvm-5.0.2-lib/lib/libLLVM-5.0.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1zmm9vy864psdnmxmv75nbmd8w9dx9sh-llvm-5.0.2-lib/lib
patching script interpreter paths in /nix/store/1zmm9vy864psdnmxmv75nbmd8w9dx9sh-llvm-5.0.2-lib
checking for references to /build in /nix/store/1zmm9vy864psdnmxmv75nbmd8w9dx9sh-llvm-5.0.2-lib...
```
