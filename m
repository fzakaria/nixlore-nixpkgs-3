From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.txtorcon: 18.0.2 -> 18.3.0
Date: Wed, 24 Oct 2018 04:39:49 +0000
Message-ID: <48934.c432510395@nixpkgs.nixlore.dev>
In-Reply-To: <48934@nixpkgs.nixlore.dev>
References: <48934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48934#issuecomment-432510395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48934&attempt_id=bfb35798-bb9e-4ff2-a069-74ef13edd79e)

Attempted: python36Packages.txtorcon

Partial log (click to expand)
```
1.68s call     hypothesis-python/tests/cover/test_regex.py::test_matching[True-True-\\d-is_digit]
=================== 1995 passed, 4 skipped in 444.60 seconds ===================
pytestcachePhase
cannot build derivation '/nix/store/8fw62w923nz6kiw6pp2929hm1qscnhfb-python3.6-hyperlink-18.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i9yzl919kc95g40p6fdq5pb19a9drmcs-python3.6-Twisted-18.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r856vmm9arq2dk18x75xbyz6phgwzgzp-python3.6-cryptography-2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3lz25i94g9989ral2w959wsvnsc9hbvh-python3.6-pyOpenSSL-18.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i2qqa68iw7xb8cs47m9bg5i54sfw7qg2-python3.6-service_identity-17.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/apgn0ra1mrv671j9x3dw3z61yv8nnqrg-python3.6-txtorcon-18.3.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/apgn0ra1mrv671j9x3dw3z61yv8nnqrg-python3.6-txtorcon-18.3.0.drv' failed
```
