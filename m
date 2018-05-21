From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn2: 2.0.4 -> 2.0.5
Date: Mon, 21 May 2018 02:54:35 +0000
Message-ID: <40852.c390539886@nixpkgs.nixlore.dev>
In-Reply-To: <40852@nixpkgs.nixlore.dev>
References: <40852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40852#issuecomment-390539886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40852&attempt_id=04a36224-508f-406a-ad1f-280ef15574f0)

Attempted: libidn2

Partial log (click to expand)
```
cannot build derivation '/nix/store/3nl2pl3fai2sy7j464r8wswinlb7d096-clang-wrapper-5.0.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/f6c74ldrvjmwqf9cvivj579gwxl2hni2-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/7wvlz8lazbgr3ff4qymvdyz2zwzrda8s-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r47fj3ihvsc99dbfgaw518z1whbn2ky4-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ljqw6v3lm566jdzhbvdx6lhhy76ma815-gettext-0.19.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/snb8ams4813gw2fnx5jx3112lkp36k87-libunistring-0.9.9.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/lafd71fb9fxah64siv90zlrxbn2qgkjn-perl-gettext-1.07.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/pawx067xfs0fmiqb06fhlz28qgkfnjj4-help2man-1.47.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/fp2kah30dhh9wchqgzkyin39m4nm9kqa-libidn2-2.0.5.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/fp2kah30dhh9wchqgzkyin39m4nm9kqa-libidn2-2.0.5.drv' failed
```
