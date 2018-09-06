From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.geopandas: 0.3.0 -> 0.4.0
Date: Thu, 06 Sep 2018 16:33:59 +0000
Message-ID: <46165.c419159647@nixpkgs.nixlore.dev>
In-Reply-To: <46165@nixpkgs.nixlore.dev>
References: <46165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46165#issuecomment-419159647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46165&attempt_id=60699629-09b5-428c-b42a-556115f91331)

Attempted: python2.pkgs.geopandas, python3.pkgs.geopandas

Partial log (click to expand)
```
    other.crs))

geopandas/tests/test_types.py::TestSeries::()::test_select
  /build/source/geopandas/geoseries.py:131: FutureWarning: 'select' is deprecated and will be removed in a future release. You can use .loc[labels.map(crit)] as a replacement
    val = getattr(super(GeoSeries, self), mtd)(*args, **kwargs)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
= 301 passed, 14 skipped, 1 deselected, 7 xfailed, 2 warnings in 35.01 seconds =
/nix/store/a954cr59ybi6scs6dsn83ds3gpn6dcsc-python2.7-geopandas-0.4.0
/nix/store/9587wp189spa5098p8ckymaiml0qrnz0-python3.6-geopandas-0.4.0
```
