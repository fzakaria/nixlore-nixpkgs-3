From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm6: 6.0.0 -> 6.0.1
Date: Fri, 29 Jun 2018 00:05:16 +0000
Message-ID: <42747.c401208758@nixpkgs.nixlore.dev>
In-Reply-To: <42747@nixpkgs.nixlore.dev>
References: <42747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42747#issuecomment-401208758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42747&attempt_id=c4154253-0db9-42a5-9699-de545ba94ebb)

Attempted: llvm_6, clang_6

Partial log (click to expand)
```
cannot build derivation '/nix/store/1dsfal05y7siqgwsm8hp7jn9wxshniqh-python2.7-hypothesis-3.45.2.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/30rvghgryifx9ld94bq18vgb57j2pjv8-python2.7-chardet-3.0.4.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/474xn6rzvingxxlpkfy48bfj2gszvx6f-python2.7-cryptography-2.2.2.drv': 22 dependencies couldn't be built
cannot build derivation '/nix/store/bhj4c3spxs018nvvg0r9cxqr7sb5daaz-python2.7-pyOpenSSL-18.0.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/gg8mv1a3a73qgf5a6w14jzs0yc9v230r-python2.7-urllib3-1.23.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/x50wk7jwdz3ls5p6glviysh8y56dgyap-python2.7-requests-2.19.1.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/kipfm97cc9623hhk3ygja16pniwakfhb-python2.7-Sphinx-1.7.5.drv': 24 dependencies couldn't be built
cannot build derivation '/nix/store/40dfigraclq6rs8pp4v1qslzi6mgcidw-clang-manpages-6.0.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/fp1qwwpkbhg36p8vpx16451al6jxrpv1-clang-wrapper-6.0.1.drv': 12 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/fp1qwwpkbhg36p8vpx16451al6jxrpv1-clang-wrapper-6.0.1.drv', '/nix/store/qj46cq4c6yjgprab5297hla3axb3lq9x-llvm-6.0.1.drv' failed
```
