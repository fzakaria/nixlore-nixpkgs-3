From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mapnik: Fix build
Date: Sun, 09 Sep 2018 21:39:38 +0000
Message-ID: <46441.c419746943@nixpkgs.nixlore.dev>
In-Reply-To: <46441@nixpkgs.nixlore.dev>
References: <46441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46441#issuecomment-419746943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46441&attempt_id=397b356a-5c15-4ced-b276-29d648f8731e)

Attempted: python27Packages.python-mapnik, python36Packages.python-mapnik

Partial log (click to expand)
```
/build/hdf-4.2.14/hdf/src/hfile.h:274:7: error: unknown type name 'uint16'
       uint16      maxref;       /* highest ref in this file */
       ^~~~~~
/build/hdf-4.2.14/hdf/src/vgint.h:86:7: error: unknown type name 'int16'
building of '/nix/store/k2n0n7sfk1cz5qjj80adqx82sr67frm3-hdf-4.2.14.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6crj09pvjs4qlmaki552jwq2xb86z5jh-gdal-2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6q9wwnw2qnpky33qflcmah7kr37dw0ix-mapnik-3.0.13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g4r4jg4vd813cl06an13wrysdnwbv9li-python2.7-python-mapnik-3.0.13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7i74c1rzmkh4a3wirkw9nlavnm76lbcy-python3.6-python-mapnik-3.0.13.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7i74c1rzmkh4a3wirkw9nlavnm76lbcy-python3.6-python-mapnik-3.0.13.drv', '/nix/store/g4r4jg4vd813cl06an13wrysdnwbv9li-python2.7-python-mapnik-3.0.13.drv' failed
```
