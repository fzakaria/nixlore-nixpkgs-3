From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mahotas: skip `test_moments.test_normalize` testcase
Date: Mon, 17 Sep 2018 19:18:47 +0000
Message-ID: <46793.c422137309@nixpkgs.nixlore.dev>
In-Reply-To: <46793@nixpkgs.nixlore.dev>
References: <46793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46793#issuecomment-422137309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46793&attempt_id=566690e2-a15d-4681-9022-ad9110317018)

Attempted: python27Packages.mahotas, python36Packages.mahotas

Partial log (click to expand)
```
mahotas.tests.test_zernike.test_zernike ... ok
mahotas.tests.test_zernike.test_zernike_cm ... ok
mahotas.tests.test_zernike.test_not_nan ... ok

----------------------------------------------------------------------
Ran 321 tests in 15.052s

OK (skipped=1)
/nix/store/i582axb0q15asq1qbpa79rwrdfzvzyb7-python2.7-mahotas-1.4.2
/nix/store/ywib1j4x9wwjz2jwrfck3vgn8hc9vmsj-python3.6-mahotas-1.4.2
```
