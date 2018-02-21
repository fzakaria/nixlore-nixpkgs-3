From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdbook: init at 0.1.3
Date: Wed, 21 Feb 2018 00:34:26 +0000
Message-ID: <35250.c367171802@nixpkgs.nixlore.dev>
In-Reply-To: <35250@nixpkgs.nixlore.dev>
References: <35250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35250#issuecomment-367171802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35250&attempt_id=ff52a776-5bae-4d13-bfd7-82d989f7e49b)

Partial log (click to expand)
```
cannot build derivation '/nix/store/d6adqr78k0r3dkbwdw1aw2dvmg0qpbv6-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1srab01w45mf8sq84v490z7g2x393240-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/ysgr8mc5x5jn23zlx8526zrywdhymqms-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/k45a8czj6hhkp3gdfzf9msn6wczy9z36-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/f94xyc6glqgzmy3pq9rjrcg2j6arjimd-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/31a3lv5912r9z23snbq8zry9cqn0jji4-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/l336s50mcqp3qabawxwdy4rsk5p6hmhc-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/rac5c9l9iiql1jh3lg3snd2v07k4f21s-mdbook-0.1.3-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5ifj3li7v7c7g9i82ws24v6wdc8nd4v2-mdbook-0.1.3.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5ifj3li7v7c7g9i82ws24v6wdc8nd4v2-mdbook-0.1.3.drv' failed
```
