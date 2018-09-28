From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Fri, 28 Sep 2018 22:42:20 +0000
Message-ID: <47023.c425585943@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-425585943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=4f911018-3528-4d86-9d36-bbc1186daef2)

Attempted: pkgsCross.raspberryPi.nethack, nethack-qt, nethack

The following builds were skipped because they don't evaluate on x86_64-darwin: nethack-x11

Partial log (click to expand)
```
cannot build derivation '/nix/store/lj77mn22l9q0xvfydin8z3jkvrkzq781-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vf10qmijhs25x1bm8k79mr24zdszxgj7-attr-2.4.47-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mqqfipgzpic9a5ka7447k2zpg8dra1kq-gmp-6.1.2-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6c0qlrk0m3cwyqgzz0yiv0zrh2p8dvg9-gzip-1.9-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9m7aiwzm96ca3m8jpflwjz9k90p99q5r-ncurses-6.1-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qppc9b7angsqahpnn01bza4kfbxhqz37-acl-2.2.52-armv6l-unknown-linux-gnueabihf.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yb3bhm4xc7cad0ixb6sb9kq3vj58amf8-less-530-armv6l-unknown-linux-gnueabihf.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3ykqngzaw315kg08pk2cckhxwv44xj58-coreutils-8.29-armv6l-unknown-linux-gnueabihf.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3rd3wlwspamvz0vhh8nz8aavpik7vcbs-nethack-3.6.1-armv6l-unknown-linux-gnueabihf.drv': 5 dependencies couldn't be built
error: build of '/nix/store/3rd3wlwspamvz0vhh8nz8aavpik7vcbs-nethack-3.6.1-armv6l-unknown-linux-gnueabihf.drv', '/nix/store/9h1b2jizjcabn5mzdmfzhpir79pa5b8i-nethack-qt-3.6.1.drv' failed
```
