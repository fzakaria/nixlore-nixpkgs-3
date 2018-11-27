From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sure: 1.2.24 -> 1.4.11
Date: Tue, 27 Nov 2018 23:38:11 +0000
Message-ID: <51140.c442260426@nixpkgs.nixlore.dev>
In-Reply-To: <51140@nixpkgs.nixlore.dev>
References: <51140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51140#issuecomment-442260426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51140&attempt_id=1d944e3a-ad81-4d80-82b8-e95ea3d3df78)

Attempted: python2Packages.sure, python3Packages.sure

Partial log (click to expand)
```
safe_repr should return a sorted repr ... ok
test_safe_repr.test_nested_dict
dicts nested inside values should also get sorted ... ok
test_safe_repr.test_unicode
dicts with unicode should work properly ... ok

----------------------------------------------------------------------
Ran 142 tests in 1.075s

OK
```
