From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpipeline: 1.4.1 -> 1.5.0
Date: Tue, 27 Feb 2018 11:53:48 +0000
Message-ID: <35795.c368849709@nixpkgs.nixlore.dev>
In-Reply-To: <35795@nixpkgs.nixlore.dev>
References: <35795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35795#issuecomment-368849709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35795&attempt_id=ee61d431-4339-4992-9b73-d4422638c5dd)

Partial log (click to expand)
```
cannot build derivation '/nix/store/g34xql2y4mjqgr26b8ph8cjkv49a67zx-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/xfn7d3gmgmxqr0dj5xdj8zn27736b2ck-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ahmabhnxxpbrv5rq9wrqqmb7399c0xdn-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nzz0nqnwv7lnp85bns4a63a390ihjak9-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g7z7kjs136gdsdbacndrd5vcfy0aqj0j-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/1hlfsidhxw2yr4w3d892yfyhpj7s6lrq-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9ds9wf57kps0q3byvkprpp7j6gyddwa3-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/83ksgfrbxng60dsv1h3z49zb09gknmpj-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/g5agc0rlbgwxs2xhkh9wwin7r1wcgbmx-libpipeline-1.5.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/g5agc0rlbgwxs2xhkh9wwin7r1wcgbmx-libpipeline-1.5.0.drv' failed
```
