From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: fix missing include
Date: Mon, 26 Mar 2018 21:02:01 +0000
Message-ID: <37892.c376310465@nixpkgs.nixlore.dev>
In-Reply-To: <37892@nixpkgs.nixlore.dev>
References: <37892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37892#issuecomment-376310465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37892&attempt_id=0537ab46-0449-4173-8a12-0c58cd0d7721)

Attempted: virglrenderer, qemu_test

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pvsb8129rvq2pz23rbw4zrax4xq9a4yl-spice-0.13.3
shrinking /nix/store/pvsb8129rvq2pz23rbw4zrax4xq9a4yl-spice-0.13.3/lib/libspice-server.so.1.12.1
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvsb8129rvq2pz23rbw4zrax4xq9a4yl-spice-0.13.3/lib
patching script interpreter paths in /nix/store/pvsb8129rvq2pz23rbw4zrax4xq9a4yl-spice-0.13.3
checking for references to /build in /nix/store/pvsb8129rvq2pz23rbw4zrax4xq9a4yl-spice-0.13.3...
cannot build derivation '/nix/store/3c8ps1c1bsgswfmjmpkzpa5n0lsppaxh-qemu-host-cpu-only-for-vm-tests-2.11.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3c8ps1c1bsgswfmjmpkzpa5n0lsppaxh-qemu-host-cpu-only-for-vm-tests-2.11.1.drv' failed
```
