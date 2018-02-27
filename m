From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmng: 2.0.2 -> 2.0.3
Date: Tue, 27 Feb 2018 09:51:44 +0000
Message-ID: <35788.c368812871@nixpkgs.nixlore.dev>
In-Reply-To: <35788@nixpkgs.nixlore.dev>
References: <35788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35788#issuecomment-368812871
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35788&attempt_id=111ed150-075c-4a87-a9a4-ee4a74746806)

Partial log (click to expand)
```
cannot build derivation '/nix/store/dglv83c6qh1bbqy4m1xwrmdfrmng8aar-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/8k0i2h7x8ahzgybwyqy18f4f5iq4mnd9-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/x5hmc4gp7d4zljsmklcvnlapyh2nykv6-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fb1cd78ksvjsfkh0sxrbqfqkwcjbzna5-libjpeg-8d.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/45l6dqb9yh1drah0mydxk28vmlbdlvl1-libpng-apng-1.6.34.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ys5l7gj3q88cba6wn5fnplyqdacgnww6-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dy2dd8qzj71jx7b2d5w46aphnsq1z56r-libtiff-4.0.9.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/kp2095sp2h37f5blwajdjk529aib7bqj-lcms2-2.8.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/281s4pbl97xh9m9vm6cxakr88g4rj0gz-libmng-2.0.3.drv': 6 dependencies couldn't be built
error: build of '/nix/store/281s4pbl97xh9m9vm6cxakr88g4rj0gz-libmng-2.0.3.drv' failed
```
