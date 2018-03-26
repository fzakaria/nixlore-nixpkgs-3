From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: musl patches
Date: Mon, 26 Mar 2018 00:13:15 +0000
Message-ID: <37815.c376015344@nixpkgs.nixlore.dev>
In-Reply-To: <37815@nixpkgs.nixlore.dev>
References: <37815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37815#issuecomment-376015344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37815&attempt_id=81d6e842-370d-448f-a7db-c8451fc6b70b)

Attempted: qemu

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x788whk68bx14a6m037w7dpk5g3jx6yb-spice-0.13.3
shrinking /nix/store/x788whk68bx14a6m037w7dpk5g3jx6yb-spice-0.13.3/lib/libspice-server.so.1.12.1
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x788whk68bx14a6m037w7dpk5g3jx6yb-spice-0.13.3/lib
patching script interpreter paths in /nix/store/x788whk68bx14a6m037w7dpk5g3jx6yb-spice-0.13.3
checking for references to /build in /nix/store/x788whk68bx14a6m037w7dpk5g3jx6yb-spice-0.13.3...
cannot build derivation '/nix/store/970q71q3k12789p9kz8a5k7v5m02ln6w-qemu-2.11.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/970q71q3k12789p9kz8a5k7v5m02ln6w-qemu-2.11.1.drv' failed
```
