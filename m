From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libnacl: fix build on darwin
Date: Sun, 16 Sep 2018 08:22:18 +0000
Message-ID: <46731.c421722365@nixpkgs.nixlore.dev>
In-Reply-To: <46731@nixpkgs.nixlore.dev>
References: <46731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46731#issuecomment-421722365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46731&attempt_id=d1102bf3-93d7-40ba-97f7-95dbd6d8739e)

Attempted: python36Packages.libnacl, python27Packages.libnacl

Partial log (click to expand)
```
tests/unit/test_sign.py .                                                [ 76%]
tests/unit/test_version.py ...                                           [100%]

========================== 43 passed in 0.67 seconds ===========================
tests/unit/test_verify.py .......                                        [ 93%]
tests/unit/test_version.py ...                                           [100%]

========================== 43 passed in 0.70 seconds ===========================
/nix/store/75k5b375nzq72pnlx1ixjx67ydmw06dv-python3.6-libnacl-1.6.1
/nix/store/7ijz4p6ddgl1pazkly7dz9bld3dwp8wa-python2.7-libnacl-1.6.1
```
