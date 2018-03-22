From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parity: new release 1.10.0
Date: Thu, 22 Mar 2018 17:39:34 +0000
Message-ID: <37618.c375395333@nixpkgs.nixlore.dev>
In-Reply-To: <37618@nixpkgs.nixlore.dev>
References: <37618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37618#issuecomment-375395333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37618&attempt_id=b31d5427-bad1-4616-9715-fafa27115df9)

Attempted: parity, parity-beta

Partial log (click to expand)
```
cannot build derivation '/nix/store/3fzzzsfisg2h86rxs2avj2fyf752zn8b-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/217qvb799rrwclpbgf5kbjym914c906x-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/1qal8y5zj5iaivi1aqrn9zkvfyxnibvx-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/lwd9jv86adn9v3h9gbagsvxynbcqj7w2-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/vklbv0ccqvi61wiwdfkzj8l1ww41ik86-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/nqwlf2h6ysl4j4j86mifzpv4z3kpp4vi-parity-1.10.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/91xxcx1xg8d2k4r32hn58wc9v0w7nd02-parity-1.9.5-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1jbvnhwxfwi6m3hzbdlbim8yzb9ihqjh-parity-1.10.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3b3fnx2cvqvsarhdgfja7hzdf8ymswjd-parity-1.9.5.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1jbvnhwxfwi6m3hzbdlbim8yzb9ihqjh-parity-1.10.0.drv', '/nix/store/3b3fnx2cvqvsarhdgfja7hzdf8ymswjd-parity-1.9.5.drv' failed
```
