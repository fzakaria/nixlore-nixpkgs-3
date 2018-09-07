From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages:ordered-set: refactor
Date: Fri, 07 Sep 2018 06:44:32 +0000
Message-ID: <46183.c419339716@nixpkgs.nixlore.dev>
In-Reply-To: <46183@nixpkgs.nixlore.dev>
References: <46183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46183#issuecomment-419339716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46183&attempt_id=742d88d1-4dfc-462b-9482-d654f0c3aebb)

Attempted: python36Packages.ordered-set, python27Packages.ordered-set

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/ordered-set-3.0.1, inifile:
collected 28 items

test.py ............................                                     [100%]

========================== 28 passed in 0.86 seconds ===========================
/nix/store/kzb8jxi6p910v3qa6fj5v3wj5ywvah3s-python3.6-ordered-set-3.0.1
/nix/store/g2nh1xqnqvkb95n22yif8j0h0p77q5m8-python2.7-ordered-set-3.0.1
```
