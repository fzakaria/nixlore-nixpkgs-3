From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ncclient: refactor + init pythonPackages.selectors2
Date: Fri, 07 Sep 2018 11:21:32 +0000
Message-ID: <46186.c419409620@nixpkgs.nixlore.dev>
In-Reply-To: <46186@nixpkgs.nixlore.dev>
References: <46186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46186#issuecomment-419409620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46186&attempt_id=e8018f89-4413-4a96-a2ac-c5b04c2be091)

Attempted: python36Packages.selectors2, python27Packages.selectors2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/r46klhi3q9hca2rfb32awiy9s6y8gfqk-python3.6-selectors2-2.0.1/lib
patching script interpreter paths in /nix/store/r46klhi3q9hca2rfb32awiy9s6y8gfqk-python3.6-selectors2-2.0.1
running install tests
SSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSS...............................S..S..............................S................................SS
----------------------------------------------------------------------
Ran 196 tests in 3.386s

OK (SKIP=101)
/nix/store/r46klhi3q9hca2rfb32awiy9s6y8gfqk-python3.6-selectors2-2.0.1
/nix/store/nqac7c9mk4faz46d3asbnf7rpbi58ish-python2.7-selectors2-2.0.1
```
