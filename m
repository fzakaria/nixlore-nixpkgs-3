From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.mahotas: 1.4.2 -> 1.4.5
Date: Wed, 24 Oct 2018 08:26:44 +0000
Message-ID: <48972.c432561578@nixpkgs.nixlore.dev>
In-Reply-To: <48972@nixpkgs.nixlore.dev>
References: <48972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48972#issuecomment-432561578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48972&attempt_id=86e4f81d-8f94-46df-8076-8814993e44b7)

Attempted: python36Packages.mahotas

Partial log (click to expand)
```
[watershed]: Compare floating point input with integer input ... ok
mahotas.tests.test_zernike.test_zernike ... ok
mahotas.tests.test_zernike.test_zernike_cm ... ok
mahotas.tests.test_zernike.test_not_nan ... ok

----------------------------------------------------------------------
Ran 321 tests in 15.696s

OK (skipped=1)
/nix/store/cjnp97k0lzxj2bhpzw32l1aqn2smm0h8-python3.6-mahotas-1.4.5
```
