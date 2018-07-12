From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: "backport" another patch, fix crash w/Go and Octave
Date: Thu, 12 Jul 2018 17:52:42 +0000
Message-ID: <43423.c404595868@nixpkgs.nixlore.dev>
In-Reply-To: <43423@nixpkgs.nixlore.dev>
References: <43423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43423#issuecomment-404595868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43423&attempt_id=a53bf607-41c3-4c67-87e0-5f6a110e2832)

Attempted: pkgsMusl.pythonPackages.numpy

Partial log (click to expand)
```
cannot build derivation '/nix/store/r9pfqkwz0n9vsikyl2gpsf8fw2ziz4if-hook.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/06pnr823718cwpdvi3nqxdv765jiyzlf-python2.7-bootstrapped-pip-10.0.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/n4z8a7v5yj4p99630c3v8j056cx0351k-source.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/9q9nlrxx7b27kkqpz8z6kbj335m621a8-gfortran-wrapper-7.3.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/6x9sr33b1w2fkq0qnl0r80z2fdfj6gcs-python2.7-setuptools-39.2.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/gzrihmnznf5k72ba0xq0x2ym6153iafn-openblas-0.3.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/dmrsrcb8ikdpmm5vlpkn1ggvyz3xvbng-python2.7-coverage-4.5.1.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/g1idkh2fqxcbyiq8f91ii6asidf3jbf7-python2.7-nose-1.3.7.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/k10bbh25g6d6ljk9cc0y3x7n6bjly3jk-python2.7-numpy-1.14.5.drv': 11 dependencies couldn't be built
error: build of '/nix/store/k10bbh25g6d6ljk9cc0y3x7n6bjly3jk-python2.7-numpy-1.14.5.drv' failed
```
