From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 16:32:41 +0000
Message-ID: <47426.c425158891@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425158891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47426&attempt_id=67903e0f-5f15-4bfc-adf2-c6e5e4b80a38)

Attempted: texlive.combined.scheme-basic

Partial log (click to expand)
```
cannot build derivation '/nix/store/yjrrsj1salag8mf4xk2l06s7m8p9azgi-python2.7-Mako-1.0.7.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/gvhhg2cr876lvp7zq3nphp0rfa163g8k-mesa-noglu-18.2.1.drv': 36 dependencies couldn't be built
cannot build derivation '/nix/store/2j3f1vr2p3xsnjbcrkzzl5cm766d05nn-texlive-bin-2018.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/787l6yv4dgfxp4f9pp97q8kg8qs6989g-libGL-1.0.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/szb67cm34pgn1a54y8xjrb13p1pmg9bz-cairo-1.15.14.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/ch2fldk5v84fc1x2cz35az3ijcyazps8-harfbuzz-1.8.8.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/fxg0dqjcsm2y66c6z77aps7l7arzf5qs-harfbuzz-icu-1.8.8.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/mmdfqc1lrx7s7dyqmsw0vwb0dnsrfrl1-texlive-core-big.bin-2018.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/wkrrqs4zvjxm0412205391lqzaxkvaiw-texlive-combined-basic-2018.drv': 65 dependencies couldn't be built
error: build of '/nix/store/wkrrqs4zvjxm0412205391lqzaxkvaiw-texlive-combined-basic-2018.drv' failed
```
