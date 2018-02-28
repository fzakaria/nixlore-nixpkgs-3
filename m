From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ola: 0.10.5 -> 0.10.6
Date: Wed, 28 Feb 2018 09:00:50 +0000
Message-ID: <35929.c369166674@nixpkgs.nixlore.dev>
In-Reply-To: <35929@nixpkgs.nixlore.dev>
References: <35929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35929#issuecomment-369166674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35929&attempt_id=018d8f10-0ddc-422e-be96-cdb498e17a1e)

Partial log (click to expand)
```
/nix/store/yin8g6lz9qbfva2j7x8y5pd4rvdfdw2d-coreutils-8.29/bin/install -c mkheaders /nix/store/r7q0clja7gf1000amnb4b1xnipmvfv32-gfortran-7.3.0/libexec/gcc/aarch64-unknown-linux-gnu/7.3.0/install-tools/mkheaders
test -z 'strip' || strip /nix/store/r7q0clja7gf1000amnb4b1xnipmvfv32-gfortran-7.3.0/libexec/gcc/aarch64-unknown-linux-gnu/7.3.0/install-tools/fixincl
make[2]: Leaving directory '/build/build/fixincludes'
make[2]: Entering directory '/build/build/lto-plugin'
building of '/nix/store/d2zdh0yjy11hxlzmxm9fvirbl2131jk3-gfortran-7.3.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/hy651cx21whrww7xjk69j9d3sy1inksm-gfortran-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gpy9mzcgpm8wcldyijfqm8s9bl5wmsz8-openblas-0.2.20.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wxas3v9pykk2y4rsgm7drpp4g2y4jmyr-python3.6-numpy-1.14.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z4fpw0knby1v36p9nrx0qgnsxlgj8sik-ola-0.10.6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/z4fpw0knby1v36p9nrx0qgnsxlgj8sik-ola-0.10.6.drv' failed
```
