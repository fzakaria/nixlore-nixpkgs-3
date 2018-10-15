From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dopy: refactor move to python-modules
Date: Mon, 15 Oct 2018 19:05:06 +0000
Message-ID: <48164.c429975874@nixpkgs.nixlore.dev>
In-Reply-To: <48164@nixpkgs.nixlore.dev>
References: <48164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48164#issuecomment-429975874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48164&attempt_id=ee26bbd8-f096-408e-ae93-112b1a27b882)

Attempted: python2Packages.dopy, python3Packages.dopy

Partial log (click to expand)
```
running build_ext
/nix/store/sav6zmqg1azzg95j88ypr74bl8xn5a3v-python3.6-bootstrapped-pip-18.0/lib/python3.6/site-packages/setuptools/dist.py:398: UserWarning: Normalizing '0.3.7a' to '0.3.7a0'
  normalized_version,

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/fr3s4azxv2qk4wwhipfnncs7khi5bwna-python2.7-dopy-2016-01-04
/nix/store/2nrd689gi2j1bxr4g46h7rhhz70mb0n5-python3.6-dopy-2016-01-04
```
