From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: don't add -lintl on musl, either
Date: Fri, 23 Mar 2018 08:53:30 +0000
Message-ID: <37688.c375584039@nixpkgs.nixlore.dev>
In-Reply-To: <37688@nixpkgs.nixlore.dev>
References: <37688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37688#issuecomment-375584039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37688&attempt_id=c25dba27-37a0-4f79-8a9b-2527d0294cc3)

Attempted: gettext

Partial log (click to expand)
```
cannot build derivation '/nix/store/syx8advkw863jzj0110brcmh3d7xfdid-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7kgfq8zb202gq19pr09w9i1py54cq3qa-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/5k3zrz5354i24vx7wbri25c8mg8m5fis-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4icj1dwpf1lrb5hf35x3b13h8nj2rwiv-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gvrni8qkr5v5k9hrrk8wliifd29vihyy-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/y8d8mjkphiwc8r94w74wsy3y0c1zckr0-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/rxyg34jgdk0kk2dh43zlgn9ikz9k0svs-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/gm7cgjc3bgc74lc45rrnbz7df2ahkcib-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3kacb294b8lk7rgwkdvk2qbbsw83kjqs-gettext-0.19.8.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3kacb294b8lk7rgwkdvk2qbbsw83kjqs-gettext-0.19.8.drv' failed
```
