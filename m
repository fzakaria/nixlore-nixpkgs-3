From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport rust 1.26 from master.
Date: Tue, 12 Jun 2018 23:20:17 +0000
Message-ID: <41903.c396764712@nixpkgs.nixlore.dev>
In-Reply-To: <41903@nixpkgs.nixlore.dev>
References: <41903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41903#issuecomment-396764712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41903&attempt_id=16b16482-dad3-46f9-8693-211287d48a2a)

Attempted: rust_1_26.rustc

Partial log (click to expand)
```
test [rustdoc] rustdoc/foreigntype.rs ... ok
test [rustdoc] rustdoc/hidden-line.rs ... ok
test [rustdoc] rustdoc/hidden-methods.rs ... ok
test [rustdoc] rustdoc/hidden-trait-struct-impls.rs ... ok
test [rustdoc] rustdoc/impl-disambiguation.rs ... ok
test [rustdoc] rustdoc/impl-parts.rs ... ok
test [rustdoc] rustdoc/impl-parts-crosscrate.rs ... ok
test [rustdoc] rustdoc/hidden-impls.rs ... ok
building of '/nix/store/b3hn00hkclfl82l4y7i9gvrpadxgfgrc-rustc-1.26.2.drv' timed out after 4000 seconds
error: build of '/nix/store/b3hn00hkclfl82l4y7i9gvrpadxgfgrc-rustc-1.26.2.drv' failed
```
