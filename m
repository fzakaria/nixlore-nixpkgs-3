From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pvlib: 0.5.2 -> 0.6.0
Date: Sun, 14 Oct 2018 07:43:08 +0000
Message-ID: <47671.c429604004@nixpkgs.nixlore.dev>
In-Reply-To: <47671@nixpkgs.nixlore.dev>
References: <47671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47671#issuecomment-429604004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47671&attempt_id=36b0d524-1c61-4fe3-9416-eecc226e4bdd)

Attempted: python3.pkgs.pvlib

Partial log (click to expand)
```
  /nix/store/znrqxs54vz5y0q9igqlxa848ymp2jii5-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/internals.py:312: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    return self.values[slicer]
  /nix/store/znrqxs54vz5y0q9igqlxa848ymp2jii5-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/indexes/datetimelike.py:428: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    result = getitem(key)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16897 passed, 1027 skipped, 11896 deselected, 37 xfailed, 2 xpassed, 10 warnings in 630.40 seconds
builder for '/nix/store/6wzb0wkainyd8bfinszwwb26xi5xb503-python3.6-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/6lvgfwfnf6mnkxyrhymvspwnh2q49knd-python3.6-pvlib-0.6.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6lvgfwfnf6mnkxyrhymvspwnh2q49knd-python3.6-pvlib-0.6.0.drv' failed
```
