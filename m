From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.12.6 -> 1.12.8
Date: Thu, 03 May 2018 01:51:28 +0000
Message-ID: <39897.c386171941@nixpkgs.nixlore.dev>
In-Reply-To: <39897@nixpkgs.nixlore.dev>
References: <39897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39897#issuecomment-386171941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39897&attempt_id=1846a8fd-e49c-49bc-baf1-b8848c7c01d8)

Attempted: dbus

Partial log (click to expand)
```
cannot build derivation '/nix/store/06pfq6b29msgpjwj68dm96wpmfsngjqb-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8m4q9dnmwyzbv8wifa26dig2gqwc8nm8-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/3ivnl4dbcmhv91ici57pnd8la102kfj3-python-2.7.14.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/dzvz0azrvlzj3xixii8jryp8v3dvv86d-libxml2-2.9.8.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/gpsgmg84h0yxkilw7qg876d7lqgzdf5w-xcb-proto-1.12.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/k4yr2pajcp4nzpqx3v4jrzx81rj6cj4p-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ikg1x6pnpihx9r8c9dpr0rwvl4vf9vsd-libxcb-1.12.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/14206ri0dwkn8i32rdh9s86z3v4jvhbc-libX11-1.6.5.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/9krszis7g66ns40fv9wr7v2riss6mz84-dbus-1.12.8.drv': 7 dependencies couldn't be built
error: build of '/nix/store/9krszis7g66ns40fv9wr7v2riss6mz84-dbus-1.12.8.drv' failed
```
