From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] Revert "arrow-cpp: 0.9.0 -> 0.10.0"
Date: Mon, 03 Sep 2018 18:26:11 +0000
Message-ID: <45991.c418173577@nixpkgs.nixlore.dev>
In-Reply-To: <45991@nixpkgs.nixlore.dev>
References: <45991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45991#issuecomment-418173577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45991&attempt_id=c243908f-75de-4c7c-8ffe-0ac67873f7e4)

Attempted: arrow-cpp, python2Packages.pyarrow, python3Packages.pyarrow, parquet-cpp

Partial log (click to expand)
```
../../nix/store/8j80sfr6rmn7yd161v1f0f1zqm28b1g6-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/tests/dtypes/test_inference.py . [ 11%]
........................................................................ [ 12%]
........................................................................ [ 12%]
......................................................................   [ 12%]
../../nix/store/8j80sfr6rmn7yd161v1f0f1zqm28b1g6-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/tests/dtypes/test_missing.py . [ 12%]
..........................................                               [ 13%]
../../nix/store/8j80sfr6rmn7yd161v1f0f1zqm28b1g6-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/tests/frame/test_alter_axes.py . [ 13%]
building of '/nix/store/ayrh1lcxh7jv2j9nccqhb5gxlkq4z4c5-python3.6-pandas-0.23.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wpvkgpkfj82yf216mq9bw1b2mzsmgf0h-python3.6-pyarrow-0.9.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2z483l1hkwvmmv2327g3lqw5rklqkx6n-python2.7-pyarrow-0.9.0.drv', '/nix/store/wpvkgpkfj82yf216mq9bw1b2mzsmgf0h-python3.6-pyarrow-0.9.0.drv' failed
```
