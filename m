From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-gtk: 2.4.5 -> 2.4.6
Date: Fri, 06 Apr 2018 17:00:32 +0000
Message-ID: <38498.c379314443@nixpkgs.nixlore.dev>
In-Reply-To: <38498@nixpkgs.nixlore.dev>
References: <38498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38498#issuecomment-379314443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38498&attempt_id=43c9daa4-08bc-416e-8fff-e00e0b191ec0)

Attempted: wireshark-qt, wireshark-cli

Partial log (click to expand)
```
copying path '/nix/store/1izs2wjqh3raiil0bkn1vzr9xbmh1bf6-qtxmlpatterns-5.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/j4n5fiw6zfrccwkj48zylz7qllgpqili-qtbase-5.10.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/87virhm3xa5qxndy2vwy5n84hdc8zq68-qtsvg-5.10.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/lpc50p73jsk9gm6f0wy5rg63fpspp4si-qttools-5.10.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/xab61ld8q8s5hlb5y9yi0il891xg9fxk-qtdeclarative-5.10.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ndqadklsf356n60a2gh74wg2c99mi957-qtmultimedia-5.10.1' from 'https://cache.nixos.org'...
acquiring/releasing lock: Resource deadlock avoided
copying path '/nix/store/y5javdsb7krglh20h1crqshr59gr93bd-qtmultimedia-5.10.1-bin' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/bv3gsgm32rhjf8ig6n65xwfjydh94ckp-wireshark-qt-2.4.6.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/bv3gsgm32rhjf8ig6n65xwfjydh94ckp-wireshark-qt-2.4.6.drv' failed
```
