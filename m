From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getdp: init at 3.0.4
Date: Thu, 15 Nov 2018 10:47:08 +0000
Message-ID: <49871.c438998017@nixpkgs.nixlore.dev>
In-Reply-To: <49871@nixpkgs.nixlore.dev>
References: <49871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49871#issuecomment-438998017
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49871&attempt_id=3fe69f77-92e6-405d-b59a-244b015a2419)

Attempted: getdp

Partial log (click to expand)
```
cannot build derivation '/nix/store/by5p7vlw6p1hsixyliy85dim5r8xqzq5-conduit-1.3.1.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/q3pv07v48jyh8qzgpm1r8wjv6yc5va57-tls-1.4.1.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/x94qhdgjjn6pi5zhcnbxp6csmndvyvrh-connection-0.2.8.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/793ymrxpa1nmc0h9qbyb705hzaqpc6aa-yaml-0.8.32.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/qcpay92v35qx4jgpckq7krz513ah3sdv-http-client-tls-0.3.5.3.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/a1snaj0bpwzl00skil0a6xz97i0mkilf-pandoc-2.2.1.drv': 40 dependencies couldn't be built
cannot build derivation '/nix/store/2r6n4ij8p62869sx23fkhd6w9jy9nmap-rdma-core-20.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x38q8kad14rcvwi2n06k5l2pshawsw70-openmpi-3.1.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/65ish1p5gznfzx2d8qzfsgqis3laihd0-getdp-3.0.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/65ish1p5gznfzx2d8qzfsgqis3laihd0-getdp-3.0.3.drv' failed
```
