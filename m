From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pick: 2.0.1 -> 2.0.2
Date: Thu, 12 Apr 2018 09:45:46 +0000
Message-ID: <38833.c380743633@nixpkgs.nixlore.dev>
In-Reply-To: <38833@nixpkgs.nixlore.dev>
References: <38833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38833#issuecomment-380743633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38833&attempt_id=2b3dab05-723e-4a20-ba82-a6a7c31b05ce)

Attempted: pick

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z5xryhga4f9jqgcnp74w1c4pqgz0b472-pick-2.0.2
shrinking /nix/store/z5xryhga4f9jqgcnp74w1c4pqgz0b472-pick-2.0.2/bin/pick
gzipping man pages under /nix/store/z5xryhga4f9jqgcnp74w1c4pqgz0b472-pick-2.0.2/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z5xryhga4f9jqgcnp74w1c4pqgz0b472-pick-2.0.2/bin
patching script interpreter paths in /nix/store/z5xryhga4f9jqgcnp74w1c4pqgz0b472-pick-2.0.2
checking for references to /build in /nix/store/z5xryhga4f9jqgcnp74w1c4pqgz0b472-pick-2.0.2...
/nix/store/z5xryhga4f9jqgcnp74w1c4pqgz0b472-pick-2.0.2
```
