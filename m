From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.fs: 0.5.4 -> 2.1.1 refactor move to python-modules
Date: Mon, 15 Oct 2018 20:19:49 +0000
Message-ID: <48171.c429998646@nixpkgs.nixlore.dev>
In-Reply-To: <48171@nixpkgs.nixlore.dev>
References: <48171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48171#issuecomment-429998646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48171&attempt_id=0976378f-c308-4022-99c7-a84987709e89)

Attempted: python3Packages.fs, python2Packages.fs

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 764 tests in 24.257s

FAILED (failures=6, errors=344, skipped=55)
building of '/nix/store/kl0p49db2dspl4blr2il1ya7aycqjz7w-python2.7-pyftpdlib-1.5.4.drv' timed out after 3600 seconds
building of '/nix/store/pvgmwhf0h6aqcmhl5kg1wp2b6csfib3n-python3.6-pyftpdlib-1.5.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/c5zwn1qizd5g72hvyclw7381i43pqx13-python2.7-fs-2.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j4p741sl4zf7mk286qg85dn0zfhrffq5-python3.6-fs-2.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c5zwn1qizd5g72hvyclw7381i43pqx13-python2.7-fs-2.1.1.drv', '/nix/store/j4p741sl4zf7mk286qg85dn0zfhrffq5-python3.6-fs-2.1.1.drv' failed
```
