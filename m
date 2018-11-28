From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 15:38:38 +0000
Message-ID: <49409.c442491637@nixpkgs.nixlore.dev>
In-Reply-To: <49409@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#issuecomment-442491637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49409&attempt_id=adbfdd84-9d4e-40b6-bcb8-504ee792e6a6)

Attempted: pythonPackages.thumbor, pythonPackages.piexif, python3Packages.piexif

Partial log (click to expand)
```
test_logger_should_not_be_null (tests.test_utils.UtilsTestCase) ... ok

----------------------------------------------------------------------
Ran 492 tests in 33.385s

OK (SKIP=1)
Joining threads....
/nix/store/yybv9iy8q83qjnddxmh5njlmvfyr986h-python2.7-thumbor-6.5.2
/nix/store/rldf72y0rrn5j51pldlmwn3liyv4rh67-python2.7-piexif-1.1.2
/nix/store/w6xxv2x02b529wghg61qzl7lmn6iqsrn-python3.7-piexif-1.1.2
```
