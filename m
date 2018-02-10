From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmpi: 1.10.7->3.0.0, add markuskowa as maintainer
Date: Sat, 10 Feb 2018 10:44:09 +0000
Message-ID: <34065.c364642604@nixpkgs.nixlore.dev>
In-Reply-To: <34065@nixpkgs.nixlore.dev>
References: <34065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34065#issuecomment-364642604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34065&attempt_id=6ccf3185-b413-4d88-b8ec-a98344af7cf7)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3bqpl3rd0z8i8gy4m7ga2jjcskgnilrx-hdf5-1.10.1
/nix/store/3bqpl3rd0z8i8gy4m7ga2jjcskgnilrx-hdf5-1.10.1/share/hdf5_examples/run-all-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/3bqpl3rd0z8i8gy4m7ga2jjcskgnilrx-hdf5-1.10.1/share/hdf5_examples/hl/run-hl-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/3bqpl3rd0z8i8gy4m7ga2jjcskgnilrx-hdf5-1.10.1/share/hdf5_examples/hl/c/run-hlc-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/3bqpl3rd0z8i8gy4m7ga2jjcskgnilrx-hdf5-1.10.1/share/hdf5_examples/c/run-c-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/3bqpl3rd0z8i8gy4m7ga2jjcskgnilrx-hdf5-1.10.1/bin/h5redeploy: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/3bqpl3rd0z8i8gy4m7ga2jjcskgnilrx-hdf5-1.10.1/bin/h5pcc: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/3bqpl3rd0z8i8gy4m7ga2jjcskgnilrx-hdf5-1.10.1...
cannot build derivation '/nix/store/jjab2xdv5wnch7ji38cxkkhjcbiby2rm-python3.6-h5py-2.7.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jjab2xdv5wnch7ji38cxkkhjcbiby2rm-python3.6-h5py-2.7.1.drv' failed
```
