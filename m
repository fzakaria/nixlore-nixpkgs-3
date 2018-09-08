From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Sat, 08 Sep 2018 23:15:03 +0000
Message-ID: <45925.c419679053@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-419679053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45925&attempt_id=5075565e-3a1e-4dd9-ae3e-147a4f00ebca)

Attempted: python37Packages.pyslurm

Partial log (click to expand)
```
    1/0
ZeroDivisionError: integer division or modulo by zero
Exception ignored in: <yield_from_pep380.test_broken_getattr_handling.<locals>.Broken object at 0xffff7457af98>
Traceback (most recent call last):
  File "tests/run/yield_from_pep380.pyx", line 574, in yield_from_pep380.test_broken_getattr_handling.Broken.__getattr__
    1/0
ZeroDivisionError: integer division or modulo by zero
building of '/nix/store/m0hj1w7m861l8zh0p92ac4kcll7vz7n4-python3.7-Cython-0.28.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/2p138wgpfhlzd6k2nkkyx5yirllnxkm6-python3.7-pyslurm-20180908.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2p138wgpfhlzd6k2nkkyx5yirllnxkm6-python3.7-pyslurm-20180908.drv' failed
```
