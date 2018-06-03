From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHCJS 8.4/8.2 in sandboxed builds
Date: Sun, 03 Jun 2018 18:03:30 +0000
Message-ID: <41411.c394179903@nixpkgs.nixlore.dev>
In-Reply-To: <41411@nixpkgs.nixlore.dev>
References: <41411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41411#issuecomment-394179903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41411&attempt_id=c2d196f2-a191-4a59-ba71-806ee3bf8542)

Attempted: haskell.compiler.ghcjs

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/4lrssfqng071589zf43gq6ligr9mqfk3-ghcjs-8.2.0.1-data
checking for references to /build in /nix/store/4lrssfqng071589zf43gq6ligr9mqfk3-ghcjs-8.2.0.1-data...
building '/nix/store/r68rwhsyf30k0pj4256crajn1d8niw3p-ghcjs-8.2.0.1.drv'...
unpacking sources
unpacking source archive /nix/store/ryrzdq9h920v6955vzw6664cinkakwql-configured-ghcjs-src
source root is configured-ghcjs-src
building
/nix/store/b3fh3zb6jn9p6y54kzcg8ypaddghx2lg-ghcjs-8.2.0.1/bin: No such file or directory
builder for '/nix/store/r68rwhsyf30k0pj4256crajn1d8niw3p-ghcjs-8.2.0.1.drv' failed with exit code 1
error: build of '/nix/store/r68rwhsyf30k0pj4256crajn1d8niw3p-ghcjs-8.2.0.1.drv' failed
```
