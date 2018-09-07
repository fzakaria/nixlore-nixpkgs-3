From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages:ordered-set: refactor
Date: Fri, 07 Sep 2018 06:44:27 +0000
Message-ID: <46183.c419339697@nixpkgs.nixlore.dev>
In-Reply-To: <46183@nixpkgs.nixlore.dev>
References: <46183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46183#issuecomment-419339697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46183&attempt_id=50f61aeb-20a9-43ec-b8dc-7bfa9e2d182c)

Attempted: python36Packages.ordered-set, python27Packages.ordered-set

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/ordered-set-3.0.1, inifile:
collected 28 items

test.py ............................                                     [100%]

========================== 28 passed in 0.45 seconds ===========================
/nix/store/pp3gny5i1mkkyyksdswj8fv1fvw2ck00-python3.6-ordered-set-3.0.1
/nix/store/52hf2pgfkdv0cxk8as8zbkcb2p58qhr7-python2.7-ordered-set-3.0.1
```
