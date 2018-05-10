From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontconfig, misc A/V packages: No crossAttrs
Date: Thu, 10 May 2018 06:52:43 +0000
Message-ID: <40275.c387968830@nixpkgs.nixlore.dev>
In-Reply-To: <40275@nixpkgs.nixlore.dev>
References: <40275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40275#issuecomment-387968830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40275&attempt_id=3f5c1223-4e24-4d1d-a8d3-ece65aae8357)

Attempted: fontconfig

Partial log (click to expand)
```
cannot build derivation '/nix/store/i3nyi1vl09nbhj6i4jgv2j06cg1swxzd-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/21psj3hrm2a19gyhq88clqy1wllfvxn8-python-2.7.15.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/ylz0p1bfs74xjlkfiqxr74wpa9ldwjza-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/mmzl44dxhxzawpljyfj0bjpbn0j06q5c-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/605nmqi4bfx2a1vpz45lbf4m2fjq7nd6-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/4bsp7likyvq55m2bxba8ys5y0mwr2wj3-python-2.7.15.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/zj6zl9mcqylp9rvp7l41izvsp4vqjj4k-libxml2-2.9.8.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/dvj5fm0zn0h60ykcx3mqk272rf2b03ci-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/38xvb2vvg73gqqxsf5cy0pwazhcvmaz5-fontconfig-2.12.6.drv': 8 dependencies couldn't be built
error: build of '/nix/store/38xvb2vvg73gqqxsf5cy0pwazhcvmaz5-fontconfig-2.12.6.drv' failed
```
