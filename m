From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxcb: 1.12 -> 1.13
Date: Sun, 23 Sep 2018 13:56:26 +0000
Message-ID: <47219.c423818396@nixpkgs.nixlore.dev>
In-Reply-To: <47219@nixpkgs.nixlore.dev>
References: <47219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47219#issuecomment-423818396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47219&attempt_id=a286e7a6-77c3-4b4a-bf36-f898c4666a17)

Attempted: xorg.libxcb

Partial log (click to expand)
```
cannot build derivation '/nix/store/bbmy57k80yb9fslmqz5h301ryrlfjhlr-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/wgym9v7llkrw8dbimvn5n0mlk50h074f-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/8dgri6q18sv8552gmkqw8l39sv4cwx08-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/krwr609dihh275hfgw2ypb4xbz9m4dqn-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/k3qa5iyjmgs7ihgy2iac71w74iijwg1b-python-2.7.15.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/hmkblsq73g4207cjsphymzfhspwqxh82-libxml2-2.9.8.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/528avi2r4nkzfd32i644rvjzvcxajzih-xcb-proto-1.13.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/pxqpq5v9gm434kjwsdw2806l0v7ihfd8-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/blxp3kcyka80m0z2l2kqaqj51zmar0bi-libxcb-1.13.drv': 10 dependencies couldn't be built
error: build of '/nix/store/blxp3kcyka80m0z2l2kqaqj51zmar0bi-libxcb-1.13.drv' failed
```
