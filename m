From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpbkdf2: init at 0.2
Date: Sat, 03 Nov 2018 14:39:34 +0000
Message-ID: <47988.c435592897@nixpkgs.nixlore.dev>
In-Reply-To: <47988@nixpkgs.nixlore.dev>
References: <47988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47988#issuecomment-435592897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47988&attempt_id=9084efb0-4fc9-438f-b69d-e84e21328d96)

Attempted: python2.pkgs.fastpbkdf2, python3.pkgs.fastpbkdf2

Partial log (click to expand)
```
tests/test_fastpbkdf2.py .......                                         [100%]

=========================== 7 passed in 2.01 seconds ===========================
pytestcachePhase
tests/test_fastpbkdf2.py .......                                         [100%]

=========================== 7 passed in 2.01 seconds ===========================
pytestcachePhase
/nix/store/8rrnp1crpv52d3gpxzl7f7qlziraryh8-python2.7-fastpbkdf2-0.2
/nix/store/7rgvbzaqx4c8kd1f692sami9z16fnmcb-python3.6-fastpbkdf2-0.2
```
