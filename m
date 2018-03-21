From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxshmfence: 1.2 -> 1.3
Date: Wed, 21 Mar 2018 00:39:34 +0000
Message-ID: <37489.c374804271@nixpkgs.nixlore.dev>
In-Reply-To: <37489@nixpkgs.nixlore.dev>
References: <37489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37489#issuecomment-374804271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37489&attempt_id=5c93aa23-9680-4fa5-b9d0-481898fe0714)

Attempted: xorg.libxshmfence

Partial log (click to expand)
```
cannot build derivation '/nix/store/sdzyxdvzgc5bpw6g8314icm46l70srz1-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/b24hivwgz3dj438h43afs93hk8jxqk97-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3wm50y39iqh3na3wcq9vq97x1gv6lggc-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jsaisjp5bklg2b1gval21smdzyxlcfhp-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/gyay9d9circ5ldppy097wavcfzpmj695-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dga5cmxxkwi5wjxz5cc4amgq1cn76vs1-stdenv-linux.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/3k9yqfqj2fgf22ci8bk1azrcc2r6sjp7-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/majqm9brig8df88kb9hxfqf2j0qh17hd-xproto-7.0.31.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/c69f61dg1yi5b81vpm5dimi1zch9zah4-libxshmfence-1.3.drv': 4 dependencies couldn't be built
error: build of '/nix/store/c69f61dg1yi5b81vpm5dimi1zch9zah4-libxshmfence-1.3.drv' failed
```
