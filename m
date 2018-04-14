From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {cc,bintools}-wrapper: fix removal of unsupported hardening flags
Date: Sat, 14 Apr 2018 18:44:37 +0000
Message-ID: <38941.c381350900@nixpkgs.nixlore.dev>
In-Reply-To: <38941@nixpkgs.nixlore.dev>
References: <38941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38941#issuecomment-381350900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38941&attempt_id=1845a38d-5fcd-4f5b-ad39-bdd6e1aeb912)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/sxxnq272din879v9n750bqmwiclqfw6y-cctools-port-895.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/7zrqhnxkgdpsb2nmwvlz4n5g0k3ld620-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2vq3yv7dsa3jmb9jgxv980bbrc3rykyy-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/l1as3zrvb5nsd69cci8dz8xfazxigk1l-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6n0xsv14izpjw9bhm1frcxsdsf0x1c8g-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0ir69dpcpv62d5lm4v3i3gs9pf23bqz9-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/z58rr82fvp6m825kircywd5x6576i6za-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/x3y9m55j7irfh53as5wlxbgz8lxarp1n-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/hyadi4idk8jxzvd9g7ji1dw8xgnb662q-stdenv-darwin.drv': 35 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hyadi4idk8jxzvd9g7ji1dw8xgnb662q-stdenv-darwin.drv' failed
```
