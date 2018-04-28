From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pymc3: init at 3.2
Date: Sat, 28 Apr 2018 23:21:26 +0000
Message-ID: <39662.c385212001@nixpkgs.nixlore.dev>
In-Reply-To: <39662@nixpkgs.nixlore.dev>
References: <39662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39662#issuecomment-385212001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39662&attempt_id=80cf02ed-f0fe-43f7-b38f-e65c1c8fda15)

Attempted: python2.pkgs.patsy, python3.pkgs.patsy, python3.pkgs.pymc3

Partial log (click to expand)
```
cannot build derivation '/nix/store/c1irhqx18zhisfsnld9avd4n77z2rq7r-python3.6-docker-3.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8k10m1ra1ayf7chkvk4hk8iwjz9dh6zj-python3.6-httpretty-0.8.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gyl64x7xmvx60nyns9p29ia1vfzcf0s6-python3.6-Flask-0.12.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zg763a543d0r6xjwg8wbz7in2yp5axnf-python3.6-boto-2.47.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lh6bs57iibssbdani21aldykx04x7sgg-python3.6-numpydoc-0.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gkpd041bckyjwipj4r7dvgfgiln5awjs-python3.6-joblib-0.11.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l55hkbsd65rs3d4z6cf5vbzv542jzlyw-python3.6-moto-1.3.1.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/519jb180ig8gq4w7acfpyb6rp40mzxyc-python3.6-pandas-0.22.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/b89j6i3kqs7mr0lc766in80c897ny5v3-python3.6-pymc3-3.2.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2fk083d9l2r1j0763jb0va1fwy5yv5ms-python3.6-patsy-0.5.0.drv', '/nix/store/b89j6i3kqs7mr0lc766in80c897ny5v3-python3.6-pymc3-3.2.drv', '/nix/store/ybcv1j4sz7gndjgz9l3mr731gcx4yl4m-python2.7-patsy-0.5.0.drv' failed
```
