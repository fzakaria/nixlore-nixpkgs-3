From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: 0.3.4 -> 0.4.0
Date: Thu, 20 Sep 2018 17:40:26 +0000
Message-ID: <46955.c423271188@nixpkgs.nixlore.dev>
In-Reply-To: <46955@nixpkgs.nixlore.dev>
References: <46955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46955#issuecomment-423271188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46955&attempt_id=cda35a2e-79c0-4bed-b226-3291ba8ab496)

Attempted: nix-pin

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wj7ikqrq98k7i9qzp89gsq2qzsqs0p6j-nix-pin-0.4.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wj7ikqrq98k7i9qzp89gsq2qzsqs0p6j-nix-pin-0.4.0/bin
patching script interpreter paths in /nix/store/wj7ikqrq98k7i9qzp89gsq2qzsqs0p6j-nix-pin-0.4.0
/nix/store/wj7ikqrq98k7i9qzp89gsq2qzsqs0p6j-nix-pin-0.4.0/bin/.nix-pin-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/wj7ikqrq98k7i9qzp89gsq2qzsqs0p6j-nix-pin-0.4.0...
/nix/store/wj7ikqrq98k7i9qzp89gsq2qzsqs0p6j-nix-pin-0.4.0
```
