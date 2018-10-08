From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.osmnx: init at 0.8.2
Date: Mon, 08 Oct 2018 19:02:04 +0000
Message-ID: <46898.c427944939@nixpkgs.nixlore.dev>
In-Reply-To: <46898@nixpkgs.nixlore.dev>
References: <46898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46898#issuecomment-427944939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46898&attempt_id=2c256ce2-a033-4c84-8150-e73b0f0f0a24)

Attempted: pythonPackages.osmnx

Partial log (click to expand)
```
    return self.values[slicer]
  /nix/store/dsl1zn5j39iwc1dgmkndazn48mcyps0y-python2.7-pandas-0.23.4/lib/python2.7/site-packages/pandas/core/indexes/datetimelike.py:428: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    result = getitem(key)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16896 passed, 1030 skipped, 11887 deselected, 37 xfailed, 2 xpassed, 6 warnings in 592.54 seconds
builder for '/nix/store/khzgx4hmpgl197sbxbygwmn9kxpnmyf0-python2.7-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/kdzdr4dikzd5410aqqzf44favy8rq7q3-python2.7-geopandas-0.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bswrmii4vz8al73gnw0haxx5lnzccdb0-python2.7-osmnx-0.8.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/bswrmii4vz8al73gnw0haxx5lnzccdb0-python2.7-osmnx-0.8.1.drv' failed
```
