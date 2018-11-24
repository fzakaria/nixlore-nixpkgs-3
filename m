From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyproj: 1.9.5.1 -> unstable-2018-11-13
Date: Sat, 24 Nov 2018 22:58:55 +0000
Message-ID: <50982.c441402079@nixpkgs.nixlore.dev>
In-Reply-To: <50982@nixpkgs.nixlore.dev>
References: <50982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50982#issuecomment-441402079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50982&attempt_id=acd119e8-f5b7-4896-96b6-8bfd4a50567e)

Attempted: pythonPackages.geopandas, python3Packages.geopandas

Partial log (click to expand)
```

tests/tslibs/test_parsing.py::TestGuessDatetimeFormat::()::test_guess_datetime_format_nopadding[2011-1-3T00:00:0-%Y-%m-%dT%H:%M:%S]
  /nix/store/22gkkcp1n5vjwarb239mjpqhj11d3i9s-python2.7-python-dateutil-2.7.3/lib/python2.7/site-packages/dateutil/parser/__init__.py:46: DeprecationWarning: _timelex is a private class and may break without warning, it will be moved and or renamed in future versions.
    warnings.warn(msg, DeprecationWarning)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16896 passed, 1030 skipped, 11887 deselected, 37 xfailed, 2 xpassed, 98 warnings in 602.21 seconds
builder for '/nix/store/46s7db96ihy9zyafss162n6bwhm4648i-python2.7-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/crqn9bspsrf8pnjzmmydbz4c3ajxkfpm-python2.7-geopandas-0.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/crqn9bspsrf8pnjzmmydbz4c3ajxkfpm-python2.7-geopandas-0.4.0.drv', '/nix/store/h0vjncncg506ys672bnbqc899bkx1yi9-python3.7-geopandas-0.4.0.drv' failed
```
