From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nilearn: fix test_signal tests
Date: Tue, 18 Sep 2018 18:12:31 +0000
Message-ID: <46850.c422493963@nixpkgs.nixlore.dev>
In-Reply-To: <46850@nixpkgs.nixlore.dev>
References: <46850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46850#issuecomment-422493963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46850&attempt_id=e70184f6-b221-40dd-944d-e724ce660887)

Attempted: python27Packages.nilearn, python36Packages.nilearn

Partial log (click to expand)
```
nilearn/signal.py                              169     55    67%
nilearn/version.py                              25      8    68%
----------------------------------------------------------------
TOTAL                                         4009   2433    39%
----------------------------------------------------------------------
Ran 161 tests in 61.525s

OK
/nix/store/52a6z8n2yqnb57rndzvvbazxgx6z3pay-python2.7-nilearn-0.4.2
/nix/store/z20vdpi24686c8pmr09kndjyags1irx4-python3.6-nilearn-0.4.2
```
