From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport rust 1.26 from master.
Date: Tue, 12 Jun 2018 23:17:03 +0000
Message-ID: <41903.c396764132@nixpkgs.nixlore.dev>
In-Reply-To: <41903@nixpkgs.nixlore.dev>
References: <41903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41903#issuecomment-396764132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41903&attempt_id=cbf4d42e-5514-48db-81cb-0273190078df)

Attempted: rust_1_26.cargo

Partial log (click to expand)
```
   Compiling rustc_llvm v0.0.0 (file:///build/rustc-1.26.2-src/src/librustc_llvm)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
building of '/nix/store/88f49fbf0apdyq4vb0zwfi471mqw4w31-rustc-1.26.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/dc08vmfv0w2iiias9vv2nsdb3qnkjs0a-cargo-1.26.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dc08vmfv0w2iiias9vv2nsdb3qnkjs0a-cargo-1.26.2.drv' failed
```
