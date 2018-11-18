From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python36Packages.distributed: 1.24.0 -> 1.24.1
Date: Sun, 18 Nov 2018 20:26:58 +0000
Message-ID: <50621.c439722972@nixpkgs.nixlore.dev>
In-Reply-To: <50621@nixpkgs.nixlore.dev>
References: <50621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50621#issuecomment-439722972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50621&attempt_id=534bcc6e-5812-4340-b548-c5a55efd4390)

Attempted: python36Packages.distributed

Partial log (click to expand)
```
  /nix/store/qfdbglqq4rmjv33y3nhi5qlifgxyg34m-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/indexes/datetimelike.py:428: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    result = getitem(key)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16897 passed, 1027 skipped, 11896 deselected, 37 xfailed, 2 xpassed, 10 warnings in 639.10 seconds
builder for '/nix/store/k37vq3id2j6pmwr9dc64gghdk5yidw7x-python3.6-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/3ijbkdgli8dwgjdas8c1r2ly6440ncmm-python3.6-partd-0.3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pkhmxv2dj2c4fkg77qa375wnqjiv0qkq-python3.6-dask-0.18.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z9xhw49ylvzw5jly8p7zwhjdc1xs0jrr-python3.6-distributed-1.24.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z9xhw49ylvzw5jly8p7zwhjdc1xs0jrr-python3.6-distributed-1.24.1.drv' failed
```
