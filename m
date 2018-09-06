From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phonopy: refactor
Date: Thu, 06 Sep 2018 16:10:02 +0000
Message-ID: <46161.c419152046@nixpkgs.nixlore.dev>
In-Reply-To: <46161@nixpkgs.nixlore.dev>
References: <46161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46161#issuecomment-419152046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46161&attempt_id=58a6197d-2561-4402-b2f3-2abba869768c)

Attempted: python2.pkgs.phonopy, python3.pkgs.phonopy

Partial log (click to expand)
```
 y: array([2.990558e+01, 8.017501e+00, 3.839426e+00, 2.339812e+00,
       1.633024e+00, 1.245578e+00, 6.772900e-05, 3.625850e-04,
       2.829889e-02, 5.767737e-03])

----------------------------------------------------------------------
Ran 51 tests in 22.281s

FAILED (failures=1)
builder for '/nix/store/x3rp47k1syl5vnk7mk76i80nk7vlvsw5-python3.6-phonopy-1.13.2.107.drv' failed with exit code 1
error: build of '/nix/store/kbr90ysi7m4h0p05r7cqw20izn4h6x3w-python2.7-phonopy-1.13.2.107.drv', '/nix/store/x3rp47k1syl5vnk7mk76i80nk7vlvsw5-python3.6-phonopy-1.13.2.107.drv' failed
```
