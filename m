From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mahotas: skip `test_moments.test_normalize` testcase
Date: Mon, 17 Sep 2018 18:07:33 +0000
Message-ID: <46793.c422114793@nixpkgs.nixlore.dev>
In-Reply-To: <46793@nixpkgs.nixlore.dev>
References: <46793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46793#issuecomment-422114793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46793&attempt_id=b85a638d-dcb0-41d3-ab2a-9616a3bb0175)

Attempted: python27Packages.mahotas, python36Packages.mahotas

Partial log (click to expand)
```
[watershed]: Compare floating point input with integer input ... ok
mahotas.tests.test_zernike.test_zernike ... ok
mahotas.tests.test_zernike.test_zernike_cm ... ok
mahotas.tests.test_zernike.test_not_nan ... ok

----------------------------------------------------------------------
Ran 322 tests in 16.399s

OK (skipped=1)
error: build of '/nix/store/2ksvqdhrx3qhrss9a5h69p0z7g8v6j92-python2.7-mahotas-1.4.2.drv' failed
```
