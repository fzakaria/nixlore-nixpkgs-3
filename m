From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-control-center: 1.20.0 -> 1.20.2
Date: Wed, 28 Mar 2018 18:22:32 +0000
Message-ID: <37980.c376986870@nixpkgs.nixlore.dev>
In-Reply-To: <37980@nixpkgs.nixlore.dev>
References: <37980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37980#issuecomment-376986870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37980&attempt_id=9dbb884a-bb47-4c7d-ad51-d034cc97bdaa)

Attempted: mate.mate-control-center

Partial log (click to expand)
```
building of '/nix/store/hbh7hc1fmhgrf854fw2adjxzfq4dlvjx-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/141qh0sk0wj978wq7p03k61lzgaay8rd-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pgqs1hs22yjrj6i2wqzcmk9sbz35rx1d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f2vxqfkhjikz95k9zmirpflx6kyfqgjf-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7lpdai2dwccfwmswiwqp6cpp48pm07jr-mate-desktop-1.20.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kyjy3w9yhnrdscza22b1ng1sm1n74j40-zenity-3.28.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y05mpjzh1k3g4i7hfaysi9c4b1rc05j2-marco-1.20.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2yp6hb55xlywf5kfmlgblfvp7l3075bj-mate-settings-daemon-1.20.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3834y716qalvmxvnl189ia3wd20a6ayw-mate-control-center-1.20.2.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3834y716qalvmxvnl189ia3wd20a6ayw-mate-control-center-1.20.2.drv' failed
```
