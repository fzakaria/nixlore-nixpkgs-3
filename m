From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.fiona: 1.7.13 -> 1.8a2
Date: Wed, 24 Oct 2018 15:10:19 +0000
Message-ID: <49021.c432699293@nixpkgs.nixlore.dev>
In-Reply-To: <49021@nixpkgs.nixlore.dev>
References: <49021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49021#issuecomment-432699293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49021&attempt_id=d016fa2e-b44b-4ddd-a7a8-1c08454903ef)

Attempted: python3Packages.fiona, python3Packages.geopandas, python2Packages.fiona, python2Packages.geopandas

Partial log (click to expand)
```
    other.crs))

geopandas/tests/test_types.py::TestSeries::()::test_select
  /build/source/geopandas/geoseries.py:131: FutureWarning: 'select' is deprecated and will be removed in a future release. You can use .loc[labels.map(crit)] as a replacement
    val = getattr(super(GeoSeries, self), mtd)(*args, **kwargs)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 44 failed, 198 passed, 6 skipped, 1 deselected, 7 xfailed, 2 warnings, 67 error in 56.47 seconds
builder for '/nix/store/k4i6vsx3incpwx3vh73d0d94fvz2aaqw-python2.7-geopandas-0.4.0.drv' failed with exit code 1
error: build of '/nix/store/fk2hg2jw7h1v6wdglfvi6in3lzs160wm-python3.6-geopandas-0.4.0.drv', '/nix/store/k4i6vsx3incpwx3vh73d0d94fvz2aaqw-python2.7-geopandas-0.4.0.drv' failed
```
