From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.geopandas: 0.3.0 -> 0.4.0
Date: Thu, 06 Sep 2018 17:33:31 +0000
Message-ID: <46165.c419178349@nixpkgs.nixlore.dev>
In-Reply-To: <46165@nixpkgs.nixlore.dev>
References: <46165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46165#issuecomment-419178349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46165&attempt_id=4c10936b-542f-4b45-8649-598349e6383b)

Attempted: python2.pkgs.geopandas, python3.pkgs.geopandas

Partial log (click to expand)
```
cannot build derivation '/nix/store/k8d54sbry62hx1zvs5ddb4dnn4mhlyqw-python2.7-Fiona-1.7.13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/713nv7zxrw7ggmapjrbjq60h2l49q21i-python3.6-Fiona-1.7.13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kqwfrljj9k9aap9035dg13bvkinm0q93-python2.7-geopandas-0.4.0.drv': 2 dependencies couldn't be built
................................                                         [ 94%]
../../nix/store/8j80sfr6rmn7yd161v1f0f1zqm28b1g6-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/tests/tseries/offsets/test_ticks.py . [ 94%]
.....................................................................    [ 94%]
../../nix/store/8j80sfr6rmn7yd161v1f0f1zqm28b1g6-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/tests/tseries/offsets/test_yqm_offsets.py . [ 94%]
building of '/nix/store/qa3qf1ckgx2aiq3ngqm1ir2dqqf3wzp1-python3.6-pandas-0.23.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/1yijcwkdlhnbfwnrghnwszvrakwj6168-python3.6-geopandas-0.4.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/1yijcwkdlhnbfwnrghnwszvrakwj6168-python3.6-geopandas-0.4.0.drv', '/nix/store/kqwfrljj9k9aap9035dg13bvkinm0q93-python2.7-geopandas-0.4.0.drv' failed
```
