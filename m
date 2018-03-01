From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Stop forcing hmatrix-gsl to use gsl 1.16 and use gsl 2.4 instead
Date: Thu, 01 Mar 2018 14:50:07 +0000
Message-ID: <36157.c369615330@nixpkgs.nixlore.dev>
In-Reply-To: <36157@nixpkgs.nixlore.dev>
References: <36157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36157#issuecomment-369615330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36157&attempt_id=8b9dbd62-5261-40de-b8a0-1581cb5cf598)

Partial log (click to expand)
```
cannot build derivation '/nix/store/m1anc5hbgxqd0ddxhwn6h5ghqab4vj0d-random-1.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ssbc552vyrdl50lnzq3m1p4axf5zrywc-semigroups-0.18.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0hrxgk8d57wqqvw7kw9vkhph5rkmrrzk-storable-complex-0.2.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/d6wg1f4hfs9cgy83b5hb8lld10hmldwm-tf-random-0.5.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1pzmicbw94jpdmrwh29d9h1abj5lqzpa-vector-0.12.0.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/b3fpk14rgm4kv9n74ki1si5mgx6rwrwl-QuickCheck-2.10.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0a34zhq3rdy2m0b7qwacip6vvzqq227a-split-0.2.3.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fn85iz3c331mwsqjrfy6hf449gqdshcf-hmatrix-0.18.2.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/x4glixfvra6yd8z38327wqmgin9npghz-hmatrix-gsl-0.18.0.1.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/x4glixfvra6yd8z38327wqmgin9npghz-hmatrix-gsl-0.18.0.1.drv' failed
```
