From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatomic_ops: 7.6.4 -> 7.6.6
Date: Wed, 19 Sep 2018 21:45:10 +0000
Message-ID: <46253.c422969201@nixpkgs.nixlore.dev>
In-Reply-To: <46253@nixpkgs.nixlore.dev>
References: <46253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46253#issuecomment-422969201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46253&attempt_id=24227009-a58d-4e25-a263-d0c17a553d34)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nclnrah96anhibcniafi2jzzi2czkz3s-boehm-gc-7.6.6-dev
patching script interpreter paths in /nix/store/nclnrah96anhibcniafi2jzzi2czkz3s-boehm-gc-7.6.6-dev
checking for references to /build in /nix/store/nclnrah96anhibcniafi2jzzi2czkz3s-boehm-gc-7.6.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/8zcg4i8y1j0z4vw4z0s1j2w2zmd2xrnj-boehm-gc-7.6.6-doc
patching script interpreter paths in /nix/store/8zcg4i8y1j0z4vw4z0s1j2w2zmd2xrnj-boehm-gc-7.6.6-doc
checking for references to /build in /nix/store/8zcg4i8y1j0z4vw4z0s1j2w2zmd2xrnj-boehm-gc-7.6.6-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/36w7wcrrg0qk5zfjwms3bkb0q5nqm5m7-boehm-gc-7.6.6-debug
patching script interpreter paths in /nix/store/36w7wcrrg0qk5zfjwms3bkb0q5nqm5m7-boehm-gc-7.6.6-debug
checking for references to /build in /nix/store/36w7wcrrg0qk5zfjwms3bkb0q5nqm5m7-boehm-gc-7.6.6-debug...
/nix/store/ryq6r00g198lcvn9ypk96fygkyqwvdk9-boehm-gc-7.6.6
```
