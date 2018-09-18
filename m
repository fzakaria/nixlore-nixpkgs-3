From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nilearn: fix test_signal tests
Date: Tue, 18 Sep 2018 18:11:23 +0000
Message-ID: <46850.c422493623@nixpkgs.nixlore.dev>
In-Reply-To: <46850@nixpkgs.nixlore.dev>
References: <46850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46850#issuecomment-422493623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46850&attempt_id=b5f683fd-9829-4694-9934-0886b6441012)

Attempted: python27Packages.nilearn, python36Packages.nilearn

Partial log (click to expand)
```
nilearn/signal.py                              169     55    67%
nilearn/version.py                              25      8    68%
----------------------------------------------------------------
TOTAL                                         4009   2433    39%
----------------------------------------------------------------------
Ran 161 tests in 7.544s

OK
/nix/store/j5s02b4v5xdkpaa4dsdgla1gg0lhpjw5-python2.7-nilearn-0.4.2
/nix/store/nq2w8xghq91sd58djkmainvqs51acd7k-python3.6-nilearn-0.4.2
```
