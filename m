From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.8.0 -> 0.8.1
Date: Wed, 21 Feb 2018 19:34:31 +0000
Message-ID: <35283.c367444035@nixpkgs.nixlore.dev>
In-Reply-To: <35283@nixpkgs.nixlore.dev>
References: <35283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35283#issuecomment-367444035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35283&attempt_id=53ed48a4-af1e-4d12-91ca-88f7e9da739f)

Partial log (click to expand)
```
cannot build derivation '/nix/store/d6adqr78k0r3dkbwdw1aw2dvmg0qpbv6-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1srab01w45mf8sq84v490z7g2x393240-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/ysgr8mc5x5jn23zlx8526zrywdhymqms-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/k45a8czj6hhkp3gdfzf9msn6wczy9z36-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/f94xyc6glqgzmy3pq9rjrcg2j6arjimd-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/31a3lv5912r9z23snbq8zry9cqn0jji4-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/l336s50mcqp3qabawxwdy4rsk5p6hmhc-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/jks849hh7g4lfqdx91d7wzrvah2pgcdl-ripgrep-0.8.1-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k48gzj6wp82q7z11mpa4dnrab2xazx0c-ripgrep-0.8.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/k48gzj6wp82q7z11mpa4dnrab2xazx0c-ripgrep-0.8.1.drv' failed
```
