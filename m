From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 3.1.3 -> 4.0.0
Date: Mon, 19 Nov 2018 06:45:43 +0000
Message-ID: <50675.c439787883@nixpkgs.nixlore.dev>
In-Reply-To: <50675@nixpkgs.nixlore.dev>
References: <50675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50675#issuecomment-439787883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50675&attempt_id=bb649340-10da-44e4-9567-ecb28068b170)

Attempted: openmpi

Partial log (click to expand)
```
cannot build derivation '/nix/store/8y1jjk4zi6qn8wxlrgin67wa9mpsl8ng-x509-validation-1.6.11.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/by5p7vlw6p1hsixyliy85dim5r8xqzq5-conduit-1.3.1.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/q3pv07v48jyh8qzgpm1r8wjv6yc5va57-tls-1.4.1.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/x94qhdgjjn6pi5zhcnbxp6csmndvyvrh-connection-0.2.8.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/793ymrxpa1nmc0h9qbyb705hzaqpc6aa-yaml-0.8.32.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/qcpay92v35qx4jgpckq7krz513ah3sdv-http-client-tls-0.3.5.3.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/a1snaj0bpwzl00skil0a6xz97i0mkilf-pandoc-2.2.1.drv': 40 dependencies couldn't be built
cannot build derivation '/nix/store/zsx00jmjpbisrlk7yhaiigbwd4ss9dl8-rdma-core-21.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/79d399gl2qqhc1v0g21aaw482a7psnwp-openmpi-4.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/79d399gl2qqhc1v0g21aaw482a7psnwp-openmpi-4.0.0.drv' failed
```
