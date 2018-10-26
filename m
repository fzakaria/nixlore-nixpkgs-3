From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.29.1 -> 1.30.0
Date: Fri, 26 Oct 2018 15:28:16 +0000
Message-ID: <49145.c433447414@nixpkgs.nixlore.dev>
In-Reply-To: <49145@nixpkgs.nixlore.dev>
References: <49145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49145#issuecomment-433447414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49145&attempt_id=5dfeb0ef-83f0-455b-b7fd-e3209a66e472)

Attempted: cargo, rustc

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b6m5awq2vjfa430pwbj9pqz3gg8y5cnj-cargo-1.30.0
shrinking /nix/store/b6m5awq2vjfa430pwbj9pqz3gg8y5cnj-cargo-1.30.0/bin/.cargo-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6m5awq2vjfa430pwbj9pqz3gg8y5cnj-cargo-1.30.0/bin
patching script interpreter paths in /nix/store/b6m5awq2vjfa430pwbj9pqz3gg8y5cnj-cargo-1.30.0
checking for references to /build in /nix/store/b6m5awq2vjfa430pwbj9pqz3gg8y5cnj-cargo-1.30.0...
/nix/store/b6m5awq2vjfa430pwbj9pqz3gg8y5cnj-cargo-1.30.0
/nix/store/ichjgdq9pznhcbqpdw1b9wspq416bbgz-rustc-1.30.0
```
