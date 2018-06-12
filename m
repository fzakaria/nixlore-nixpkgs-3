From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport rust 1.26 from master.
Date: Tue, 12 Jun 2018 22:11:53 +0000
Message-ID: <41903.c396751223@nixpkgs.nixlore.dev>
In-Reply-To: <41903@nixpkgs.nixlore.dev>
References: <41903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41903#issuecomment-396751223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41903&attempt_id=d5397ade-ea80-4ea5-9565-45b31bc270f0)

Attempted: rust_1_26.rustc

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
install: error: unknown component: rust-docs
builder for '/nix/store/zk79r404ckmaz6ba4cp28c6ks0m6v32k-rustc-bootstrap-1.26.1.drv' failed with exit code 1
cannot build derivation '/nix/store/hz8853paapafnjv5wgxb1n4c00l1d524-rustc-1.26.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hz8853paapafnjv5wgxb1n4c00l1d524-rustc-1.26.2.drv' failed
```
