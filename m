From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Fri, 23 Feb 2018 17:02:28 +0000
Message-ID: <34477.c368071083@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-368071083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34477&attempt_id=fa8d9fac-15c7-4075-ac3b-9455b4923473)

Partial log (click to expand)
```
cannot build derivation '/nix/store/zxnn99svlf9v6fa8kvb97918r609bkqq-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vx50103swvcdmhz8gvbg8aj114pk88ri-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0xf05kq6kjnkn7qsrc2k1pbxp9yl63z5-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/dy1fqsllsii95hq07wijacz5yln1xgrl-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/4bnqcg4qm6b440w74i9w3rvprvvbqs26-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/6klpzkg42ik557195k563zm5r76sdi6z-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/z689fa6lk02wlv7vgdh1kz94w7q4di5r-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sddwz2zaslwm2rmn74imngy8jz2x3v8f-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7n0aj867jp6p9hc1gxbvl6b23jkp9c4s-ncurses-6.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/7n0aj867jp6p9hc1gxbvl6b23jkp9c4s-ncurses-6.1.drv' failed
```
