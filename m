From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sure: 1.2.24 -> 1.4.11
Date: Tue, 27 Nov 2018 20:12:57 +0000
Message-ID: <51140.c442200704@nixpkgs.nixlore.dev>
In-Reply-To: <51140@nixpkgs.nixlore.dev>
References: <51140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51140#issuecomment-442200704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51140&attempt_id=cefd278f-f95b-4315-8a73-948aa1ad9550)

Attempted: python2Packages.sure, python3Packages.sure

Partial log (click to expand)
```
safe_repr should return a sorted repr ... ok
test_safe_repr.test_nested_dict
dicts nested inside values should also get sorted ... ok
test_safe_repr.test_unicode
dicts with unicode should work properly ... ok

----------------------------------------------------------------------
Ran 142 tests in 0.906s

OK
```
