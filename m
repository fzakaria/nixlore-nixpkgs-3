From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gutenberg: init at 0.3.1
Date: Wed, 21 Feb 2018 17:55:05 +0000
Message-ID: <33975.c367413069@nixpkgs.nixlore.dev>
In-Reply-To: <33975@nixpkgs.nixlore.dev>
References: <33975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33975#issuecomment-367413069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33975&attempt_id=91d70c0a-0f45-4126-a027-1cb63e9188b0)

Partial log (click to expand)
```
cannot build derivation '/nix/store/d6adqr78k0r3dkbwdw1aw2dvmg0qpbv6-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1srab01w45mf8sq84v490z7g2x393240-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/ysgr8mc5x5jn23zlx8526zrywdhymqms-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/k45a8czj6hhkp3gdfzf9msn6wczy9z36-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/f94xyc6glqgzmy3pq9rjrcg2j6arjimd-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/31a3lv5912r9z23snbq8zry9cqn0jji4-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/l336s50mcqp3qabawxwdy4rsk5p6hmhc-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/6mwdhmdip661m8by0w3hvywag0axqw15-gutenberg-0.3.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k97q29mwbbjb9ah0gk5j3xvnw5fcwzda-gutenberg-0.3.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/k97q29mwbbjb9ah0gk5j3xvnw5fcwzda-gutenberg-0.3.0.drv' failed
```
