From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 131 -> 1.8.2
Date: Sat, 09 Jun 2018 09:01:32 +0000
Message-ID: <41293.c395952948@nixpkgs.nixlore.dev>
In-Reply-To: <41293@nixpkgs.nixlore.dev>
References: <41293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41293#issuecomment-395952948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41293&attempt_id=9fe2f4ef-75b8-49a4-b110-c1fdd4b19305)

Attempted: spice, qemu

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/a8cn5r3c8rvlal6q3m7n3yhyczysbhgp-vte-0.52.2/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/a8cn5r3c8rvlal6q3m7n3yhyczysbhgp-vte-0.52.2
shrinking /nix/store/a8cn5r3c8rvlal6q3m7n3yhyczysbhgp-vte-0.52.2/bin/vte-2.91
shrinking /nix/store/a8cn5r3c8rvlal6q3m7n3yhyczysbhgp-vte-0.52.2/lib/libvte-2.91.so.0.5200.2
strip is /nix/store/3ki967c3ij4zi1q9ycc3g1vfwr608nrb-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a8cn5r3c8rvlal6q3m7n3yhyczysbhgp-vte-0.52.2/lib  /nix/store/a8cn5r3c8rvlal6q3m7n3yhyczysbhgp-vte-0.52.2/bin
patching script interpreter paths in /nix/store/a8cn5r3c8rvlal6q3m7n3yhyczysbhgp-vte-0.52.2
checking for references to /build in /nix/store/a8cn5r3c8rvlal6q3m7n3yhyczysbhgp-vte-0.52.2...
cannot build derivation '/nix/store/blz5p68q28wxivc2q2cmbnb8p2rigzvh-qemu-2.12.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/blz5p68q28wxivc2q2cmbnb8p2rigzvh-qemu-2.12.0.drv', '/nix/store/p1w3dkpqrcm4z3g2qmpwd2ixl4y311id-spice-0.13.3.drv' failed
```
