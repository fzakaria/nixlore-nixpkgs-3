From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.dask-*: init
Date: Tue, 18 Sep 2018 18:11:04 +0000
Message-ID: <46627.c422493502@nixpkgs.nixlore.dev>
In-Reply-To: <46627@nixpkgs.nixlore.dev>
References: <46627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46627#issuecomment-422493502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46627&attempt_id=4667912c-f2b9-41e1-98e2-d0b1d0024c02)

Attempted: pythonPackages.dask-image, pythonPackages.slicerator, pythonPackages.pims, pythonPackages.dask-jobqueue, pythonPackages.dask-glm, pythonPackages.dask-ml

The following builds were skipped because they don't evaluate on aarch64-linux: pythonPackages.dask-xgboost

Partial log (click to expand)
```
cannot build derivation '/nix/store/ygqffarb34clqzghzfilrzjniv6viw95-python2.7-partd-0.3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6vr0l3c25khg7s4wj5lwpm4n2jan7sxc-python2.7-dask-0.18.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pvdb42aqn7dxibx950iyzz6hspy5q5yg-python2.7-dask-glm-0.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3lmmy6wwlpz5m5bzsixfn4fw5f8rk6ap-python2.7-distributed-1.23.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dwmjx0md9s4b3aa8c8yg72nnahj2jarl-python2.7-scikit-image-0.14.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cx8k1qnysklh56m1k4as5s1gg703nl5f-python2.7-PIMS-0.4.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5iznhlr6lwy6a1fvnl5kvpyk40qfd1fw-python2.7-dask-jobqueue-0.4.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j0is7sgdhyhvkyw7ib9l8h6pm8z5wbv5-python2.7-dask-ml-0.10.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fncanxxympxrin4pbds3gwfmfh8br178-python2.7-dask-image-0.1.1.drv': 3 dependencies couldn't be built
error: build of '/nix/store/5iznhlr6lwy6a1fvnl5kvpyk40qfd1fw-python2.7-dask-jobqueue-0.4.0.drv', '/nix/store/cx8k1qnysklh56m1k4as5s1gg703nl5f-python2.7-PIMS-0.4.1.drv', '/nix/store/fncanxxympxrin4pbds3gwfmfh8br178-python2.7-dask-image-0.1.1.drv', '/nix/store/j0is7sgdhyhvkyw7ib9l8h6pm8z5wbv5-python2.7-dask-ml-0.10.0.drv', '/nix/store/pvdb42aqn7dxibx950iyzz6hspy5q5yg-python2.7-dask-glm-0.1.0.drv' failed
```
