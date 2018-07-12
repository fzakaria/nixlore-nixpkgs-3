From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity: 1.10.8 -> 1.10.9
Date: Thu, 12 Jul 2018 14:05:04 +0000
Message-ID: <43411.c404523791@nixpkgs.nixlore.dev>
In-Reply-To: <43411@nixpkgs.nixlore.dev>
References: <43411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43411#issuecomment-404523791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43411&attempt_id=3ffa441b-bf6c-4b26-9a49-44e696f44a39)

Attempted: parity

Partial log (click to expand)
```
   = help: call with fully qualified syntax `itertools::Itertools::flatten(...)` to keep using the current method

   Compiling ethcore-migrations v0.1.0 (file:///tmp/nix-build-parity-1.10.9.drv-0/source/ethcore/migrations)
   Compiling price-info v1.7.0 (file:///tmp/nix-build-parity-1.10.9.drv-0/source/price-info)
   Compiling parity-hash-fetch v1.9.0 (file:///tmp/nix-build-parity-1.10.9.drv-0/source/hash-fetch)
   Compiling parity-ui v1.9.0 (file:///tmp/nix-build-parity-1.10.9.drv-0/source/dapps/ui)
   Compiling ethcore v1.9.0 (file:///tmp/nix-build-parity-1.10.9.drv-0/source/ethcore)
   Compiling parity-dapps v1.9.0 (file:///tmp/nix-build-parity-1.10.9.drv-0/source/dapps)
building of ‘/nix/store/xv831bghvqsk3rzr1qchn5xsvd253ddy-parity-1.10.9.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/xv831bghvqsk3rzr1qchn5xsvd253ddy-parity-1.10.9.drv’ failed
```
