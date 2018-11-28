From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 15:55:52 +0000
Message-ID: <49409.c442498356@nixpkgs.nixlore.dev>
In-Reply-To: <49409@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#issuecomment-442498356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49409&attempt_id=22f724f0-ede0-472f-aec2-4a0aae4ff24b)

Attempted: pythonPackages.thumbor, pythonPackages.piexif, python3Packages.piexif

Partial log (click to expand)
```
test_logger_should_not_be_null (tests.test_utils.UtilsTestCase) ... ok

----------------------------------------------------------------------
Ran 492 tests in 48.339s

OK (SKIP=1)
Joining threads....
/nix/store/n7rn86k9f0gm21sbz1m4vphnvk645agn-python2.7-thumbor-6.5.2
/nix/store/37bb0ylbgzi3vv5kh0q996sbln9sxw6f-python2.7-piexif-1.1.2
/nix/store/ab2qml7ys48l29wbc4xjdgnk8pgllh01-python3.7-piexif-1.1.2
```
