From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Wed, 07 Nov 2018 21:04:16 +0000
Message-ID: <49776.c436776702@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-436776702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49776&attempt_id=d3849b06-268e-40d2-bcd1-9860847f18f4)

Attempted: scs, gmsh, csdp, mxnet, scalapack

The following builds were skipped because they don't evaluate on aarch64-linux: magma

Partial log (click to expand)
```
cannot build derivation '/nix/store/by5p7vlw6p1hsixyliy85dim5r8xqzq5-conduit-1.3.1.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/q3pv07v48jyh8qzgpm1r8wjv6yc5va57-tls-1.4.1.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/x94qhdgjjn6pi5zhcnbxp6csmndvyvrh-connection-0.2.8.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/793ymrxpa1nmc0h9qbyb705hzaqpc6aa-yaml-0.8.32.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/qcpay92v35qx4jgpckq7krz513ah3sdv-http-client-tls-0.3.5.3.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/a1snaj0bpwzl00skil0a6xz97i0mkilf-pandoc-2.2.1.drv': 40 dependencies couldn't be built
cannot build derivation '/nix/store/2r6n4ij8p62869sx23fkhd6w9jy9nmap-rdma-core-20.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lbbwcz4vcny5s1byc5r3q09078ww6db6-openmpi-3.1.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/84m4d732z0bljyk7n92z56km3hqvzxwz-scalapack-2.0.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1xwavjqb73zdv68jdca499nkdvfh1lr6-mxnet-1.2.1.drv', '/nix/store/84m4d732z0bljyk7n92z56km3hqvzxwz-scalapack-2.0.2.drv', '/nix/store/vnlhzv942a7wvc3xy3n7djpp5n33qw1l-gmsh-4.0.2.drv' failed
```
