From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] systemd: patch to build on musl
Date: Fri, 23 Mar 2018 23:46:46 +0000
Message-ID: <37715.c375826544@nixpkgs.nixlore.dev>
In-Reply-To: <37715@nixpkgs.nixlore.dev>
References: <37715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37715#issuecomment-375826544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37715&attempt_id=5451e3b4-21d5-4301-a3e4-78dc2f1eeeba)

Attempted: systemd

Partial log (click to expand)
```
cannot build derivation '/nix/store/dnzw1xc38f5x4qg3lafrwh25d7xygmx5-python3-3.6.4-env.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/s32ck1b0zhvlgyfyhzgpsrkpii9y06fj-ronn-gems.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/xvnm2k2j21axqy48byviyfqwdc61d7g7-shadow-4.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/6yp923mfsv2ci81bw5v6ky8alqxy9cap-gnu-efi-3.0.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/s5k96ax3gsfg2bm9kmfgynvchqj4cigj-ronn-0.7.3.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ka686my2bcjd0c2c6n5sq8mgv9vsvwbg-util-linux-2.31.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ghgzsrkay4p5byzgnli5v38k00ncr7qa-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/sysalv51awcz8kwqcnsnmb9530gv98lb-libidn2-2.0.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/m0l7mi8ihap8kyxcp3rfrgbz3plzacbd-systemd-238.drv': 40 dependencies couldn't be built
error: build of '/nix/store/m0l7mi8ihap8kyxcp3rfrgbz3plzacbd-systemd-238.drv' failed
```
