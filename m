From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pymatgen: 2018.8.10 -> 2018.9.1
Date: Thu, 06 Sep 2018 08:25:22 +0000
Message-ID: <46132.c419009094@nixpkgs.nixlore.dev>
In-Reply-To: <46132@nixpkgs.nixlore.dev>
References: <46132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46132#issuecomment-419009094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46132&attempt_id=2613afa2-a75b-43d1-bef4-ddac07813fef)

Attempted: pythonPackages.pymatgen

Partial log (click to expand)
```
  /nix/store/0fplnr41gl5v4rdmk4hdi47im79zjg5v-python2.7-pandas-0.23.4/lib/python2.7/site-packages/pandas/core/internals.py:312: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    return self.values[slicer]
  /nix/store/0fplnr41gl5v4rdmk4hdi47im79zjg5v-python2.7-pandas-0.23.4/lib/python2.7/site-packages/pandas/core/indexes/datetimelike.py:428: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    result = getitem(key)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16896 passed, 1030 skipped, 11887 deselected, 37 xfailed, 2 xpassed, 6 warnings in 1567.28 seconds
builder for '/nix/store/b5j1ydbjjxkn2nvnxsyc4rsllrzlbkm5-python2.7-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/za7hrxw4csxq534q2myp0yrmqg5dxc31-python2.7-pymatgen-2018.9.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/za7hrxw4csxq534q2myp0yrmqg5dxc31-python2.7-pymatgen-2018.9.1.drv' failed
```
