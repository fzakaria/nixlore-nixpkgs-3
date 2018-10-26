From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.bokeh: 0.13.0 -> 1.0.0
Date: Fri, 26 Oct 2018 20:21:42 +0000
Message-ID: <49184.c433532047@nixpkgs.nixlore.dev>
In-Reply-To: <49184@nixpkgs.nixlore.dev>
References: <49184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49184#issuecomment-433532047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49184&attempt_id=67e5de41-9d7b-4f6a-a598-4e246fb2c1f6)

Attempted: python36Packages.bokeh

Partial log (click to expand)
```
    return self.values[slicer]
  /nix/store/qfdbglqq4rmjv33y3nhi5qlifgxyg34m-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/indexes/datetimelike.py:428: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    result = getitem(key)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16897 passed, 1027 skipped, 11896 deselected, 37 xfailed, 2 xpassed, 10 warnings in 596.98 seconds
builder for '/nix/store/k37vq3id2j6pmwr9dc64gghdk5yidw7x-python3.6-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/zqbs4vlplxdxrlvfcygxr4brcb665cp6-python3.6-bkcharts-0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xzs80slximfz2jdk7hv9pqlxis32pq1x-python3.6-bokeh-1.0.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/xzs80slximfz2jdk7hv9pqlxis32pq1x-python3.6-bokeh-1.0.0.drv' failed
```
