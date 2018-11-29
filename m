From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Upgrade and fix few broken python packages
Date: Thu, 29 Nov 2018 14:25:39 +0000
Message-ID: <51230.c442851897@nixpkgs.nixlore.dev>
In-Reply-To: <51230@nixpkgs.nixlore.dev>
References: <51230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51230#issuecomment-442851897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51230&attempt_id=f2a6252b-d257-4e36-ac91-2d98a72c055c)

Attempted: python3Packages.livereload, python2Packages.livereload, python2Packages.ruamel_yaml, python3Packages.ruamel_yaml, python2Packages.chalice, python3Packages.chalice, python2Packages.PyLTI, python2Packages.jmespath, python3Packages.jmespath, python2Packages.nose-randomly, python3Packages.nose-randomly, python2Packages.httpretty, python3Packages.httpretty, python3Packages.factory_boy, python3Packages.Quandl

The following builds were skipped because they don't evaluate on x86_64-linux: python3Packages.PyLTI, python2Pacakges.factory_boy, python2Pacakges.Quandl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/qh30jsqzvswr5li80v8lvw7fz437glb4-python3.7-factory_boy-2.11.1
checking for references to /build in /nix/store/qh30jsqzvswr5li80v8lvw7fz437glb4-python3.7-factory_boy-2.11.1...
running install tests

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
cannot build derivation '/nix/store/x7hc0i5k27y0mqi8z70hzzjnssdv7zpv-python3.7-Quandl-3.4.5.drv': 2 dependencies couldn't be built
error: build of '/nix/store/6vr5zw5yszprd56dw2z4r712dn5dv2qi-python3.7-chalice-1.6.1.drv', '/nix/store/gpsljmpi6j8wfqjw1kvpwccllvrr6hhy-python3.7-httpretty-0.9.6.drv', '/nix/store/x7hc0i5k27y0mqi8z70hzzjnssdv7zpv-python3.7-Quandl-3.4.5.drv' failed
```
