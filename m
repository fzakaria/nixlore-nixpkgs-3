From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srtp: 2.1.0 -> 2.2.0
Date: Mon, 21 May 2018 01:17:58 +0000
Message-ID: <40849.c390528839@nixpkgs.nixlore.dev>
In-Reply-To: <40849@nixpkgs.nixlore.dev>
References: <40849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40849#issuecomment-390528839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40849&attempt_id=c109c1c1-b613-4073-817c-ff3ed56ae2a6)

Attempted: srtp

Partial log (click to expand)
```
cannot build derivation '/nix/store/xa98xji4p1fq6svp03cn7m20smngm9da-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/swb4042fakjcxvi08qf1p3jx8nzfbibx-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/3nl2pl3fai2sy7j464r8wswinlb7d096-clang-wrapper-5.0.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/f6c74ldrvjmwqf9cvivj579gwxl2hni2-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/7wvlz8lazbgr3ff4qymvdyz2zwzrda8s-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r47fj3ihvsc99dbfgaw518z1whbn2ky4-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3vsh75ilg94535mys2g7ldmia82iqqyn-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/sdckznrj2rn9145hjgq88mn5pnvqq4md-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nsn0m6rjhdi5x7l13j97vi54x1583c3g-libsrtp-2.2.0.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/nsn0m6rjhdi5x7l13j97vi54x1583c3g-libsrtp-2.2.0.drv' failed
```
