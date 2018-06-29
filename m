From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm6: 6.0.0 -> 6.0.1
Date: Fri, 29 Jun 2018 01:06:17 +0000
Message-ID: <42747.c401217522@nixpkgs.nixlore.dev>
In-Reply-To: <42747@nixpkgs.nixlore.dev>
References: <42747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42747#issuecomment-401217522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42747&attempt_id=164c2414-e5c5-479c-8a8b-61ee3e470f6f)

Attempted: tests.cc-wrapper-clang-6, tests.cc-wrapper-libcxx-6

Partial log (click to expand)
```
cannot build derivation '/nix/store/474xn6rzvingxxlpkfy48bfj2gszvx6f-python2.7-cryptography-2.2.2.drv': 22 dependencies couldn't be built
cannot build derivation '/nix/store/bhj4c3spxs018nvvg0r9cxqr7sb5daaz-python2.7-pyOpenSSL-18.0.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/gg8mv1a3a73qgf5a6w14jzs0yc9v230r-python2.7-urllib3-1.23.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/x50wk7jwdz3ls5p6glviysh8y56dgyap-python2.7-requests-2.19.1.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/kipfm97cc9623hhk3ygja16pniwakfhb-python2.7-Sphinx-1.7.5.drv': 24 dependencies couldn't be built
cannot build derivation '/nix/store/40dfigraclq6rs8pp4v1qslzi6mgcidw-clang-manpages-6.0.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/fp1qwwpkbhg36p8vpx16451al6jxrpv1-clang-wrapper-6.0.1.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/qp77zpc0ygaisibf93mx1yjlbqbfwcjc-stdenv-darwin.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/xci6q02mq2y80i6sqi75i3p1jfpjsv8b-cc-wrapper-test.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xci6q02mq2y80i6sqi75i3p1jfpjsv8b-cc-wrapper-test.drv' failed
```
