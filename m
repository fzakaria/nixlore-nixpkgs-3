From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.xarray: 0.10.9 -> 0.11.0
Date: Sun, 18 Nov 2018 12:42:01 +0000
Message-ID: <50581.c439690005@nixpkgs.nixlore.dev>
In-Reply-To: <50581@nixpkgs.nixlore.dev>
References: <50581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50581#issuecomment-439690005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50581&attempt_id=3e1d559a-f326-4b6b-ae48-dd6b005482ff)

Attempted: python27Packages.xarray, python36Packages.xarray

Partial log (click to expand)
```
  /nix/store/v79j930zcqf9nygp01zl0zjb53mqa969-python2.7-pandas-0.23.4/lib/python2.7/site-packages/pandas/core/internals.py:312: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    return self.values[slicer]
  /nix/store/v79j930zcqf9nygp01zl0zjb53mqa969-python2.7-pandas-0.23.4/lib/python2.7/site-packages/pandas/core/indexes/datetimelike.py:428: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    result = getitem(key)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16896 passed, 1030 skipped, 11887 deselected, 37 xfailed, 2 xpassed, 6 warnings in 626.44 seconds
builder for '/nix/store/sfgg7h8zc274x7n3c4v97bjgsv4djrbz-python2.7-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/k9l6y137wf2di63v223p1dgwswdjvlck-python2.7-xarray-0.11.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/k9l6y137wf2di63v223p1dgwswdjvlck-python2.7-xarray-0.11.0.drv', '/nix/store/vf6vzn7iqg8giq3bgq03yjq9lz02zscy-python3.6-xarray-0.11.0.drv' failed
```
