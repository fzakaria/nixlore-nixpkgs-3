From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 3.1.3 -> 4.0.0
Date: Mon, 19 Nov 2018 10:39:48 +0000
Message-ID: <50675.c439848353@nixpkgs.nixlore.dev>
In-Reply-To: <50675@nixpkgs.nixlore.dev>
References: <50675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50675#issuecomment-439848353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50675&attempt_id=d2a5f8d0-caa9-4127-8036-d6472b55d2d9)

Attempted: scalapack, openmolcas, python36Packages.mpi4py

Partial log (click to expand)
```
cannot build derivation '/nix/store/793ymrxpa1nmc0h9qbyb705hzaqpc6aa-yaml-0.8.32.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/qcpay92v35qx4jgpckq7krz513ah3sdv-http-client-tls-0.3.5.3.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/a1snaj0bpwzl00skil0a6xz97i0mkilf-pandoc-2.2.1.drv': 40 dependencies couldn't be built
cannot build derivation '/nix/store/zsx00jmjpbisrlk7yhaiigbwd4ss9dl8-rdma-core-21.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/79d399gl2qqhc1v0g21aaw482a7psnwp-openmpi-4.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x4yq7qzpjsq6nmpjjkwywvsl2dlk0bdp-globalarrays-5.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sh8a4bisi1rbin97mnabfhmvhij1jsan-python3.6-mpi4py-3.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1fmfvhg0qg27z6c7zs3z7n777f7bagzp-scalapack-2.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xlkaknk8mkpzkdvy0f0qay16fdx4w4fk-openmolcas-18.09.drv': 2 dependencies couldn't be built
error: build of '/nix/store/1fmfvhg0qg27z6c7zs3z7n777f7bagzp-scalapack-2.0.2.drv', '/nix/store/sh8a4bisi1rbin97mnabfhmvhij1jsan-python3.6-mpi4py-3.0.0.drv', '/nix/store/xlkaknk8mkpzkdvy0f0qay16fdx4w4fk-openmolcas-18.09.drv' failed
```
