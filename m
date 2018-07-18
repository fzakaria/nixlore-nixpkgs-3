From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.image-match: init at 1.1.2
Date: Wed, 18 Jul 2018 09:23:32 +0000
Message-ID: <43723.c405868471@nixpkgs.nixlore.dev>
In-Reply-To: <43723@nixpkgs.nixlore.dev>
References: <43723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43723#issuecomment-405868471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43723&attempt_id=21716d15-e4f7-4d8e-bd21-8cd3092147fe)

Attempted: pythonPackages.image-match, python3Packages.image-match

Partial log (click to expand)
```
cannot build derivation '/nix/store/kz0br1c8zpdwr5xwjqkgwgnyn2hhrwl8-python3.6-partd-0.3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1kp728zwsijrmvkym64f6666bj4rv4yr-python3.6-dask-0.18.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bzd05rg6kwlf6bgvk2cxs9lfi1903dx6-python3.6-scikit-image-0.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mjqvkpwwscfzw52mwxgv2644nzh408kz-python3.6-image-match-1.1.2.drv': 1 dependencies couldn't be built
building of '/nix/store/1hg80yzbpk5md5amqsmc7sq0psxj211r-python2.7-pandas-0.23.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/zhn8hw8xpd7ksd860srga1s15m9qwiis-python2.7-partd-0.3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9505xb5zmxp025hk6dh4fbwjrbw45gav-python2.7-dask-0.18.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w6wfw7a6wr58iy4g2qzzipxirwsdqk79-python2.7-scikit-image-0.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7vc263sqm984gy4h7plyy7z4sj3lmwjf-python2.7-image-match-1.1.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7vc263sqm984gy4h7plyy7z4sj3lmwjf-python2.7-image-match-1.1.2.drv', '/nix/store/mjqvkpwwscfzw52mwxgv2644nzh408kz-python3.6-image-match-1.1.2.drv' failed
```
