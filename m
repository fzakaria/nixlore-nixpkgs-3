From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cligj: 0.4.0 -> 0.5.0
Date: Tue, 16 Oct 2018 23:14:07 +0000
Message-ID: <48584.c430433569@nixpkgs.nixlore.dev>
In-Reply-To: <48584@nixpkgs.nixlore.dev>
References: <48584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48584#issuecomment-430433569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48584&attempt_id=48c3e10d-279e-4198-baed-1a79687e66fd)

Attempted: python36Packages.cligj, python27Packages.cligj, python27Packages.osmnx, python36Packages.osmnx, python27Packages.fiona, python36Packages.fiona, python36Packages.geopandas, python27Packages.geopandas

Partial log (click to expand)
```

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16896 passed, 1030 skipped, 11887 deselected, 37 xfailed, 2 xpassed, 6 warnings in 728.94 seconds
builder for '/nix/store/5388b4v5qdgy0bkpf0mykpqbx5dgsqz8-python2.7-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/0awy3lkxqd290gfvcrn80bfbyw9bwnxf-python2.7-geopandas-0.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mzk64j6a13h3b738539vfvcz2cjij28m-python2.7-osmnx-0.8.1.drv': 2 dependencies couldn't be built
builder for '/nix/store/6wzb0wkainyd8bfinszwwb26xi5xb503-python3.6-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/w7rx878jc2b1qgcxvhapvk29827zxjrg-python3.6-geopandas-0.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vnjvgx012swy1pajrnbq630y4h7mqfrq-python3.6-osmnx-0.8.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/0awy3lkxqd290gfvcrn80bfbyw9bwnxf-python2.7-geopandas-0.4.0.drv', '/nix/store/mzk64j6a13h3b738539vfvcz2cjij28m-python2.7-osmnx-0.8.1.drv', '/nix/store/vnjvgx012swy1pajrnbq630y4h7mqfrq-python3.6-osmnx-0.8.1.drv', '/nix/store/w7rx878jc2b1qgcxvhapvk29827zxjrg-python3.6-geopandas-0.4.0.drv' failed
```
