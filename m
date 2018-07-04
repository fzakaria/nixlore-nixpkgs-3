From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.keyutils: fix build
Date: Wed, 04 Jul 2018 22:29:44 +0000
Message-ID: <42950.c402567261@nixpkgs.nixlore.dev>
In-Reply-To: <42950@nixpkgs.nixlore.dev>
References: <42950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42950#issuecomment-402567261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42950&attempt_id=7bb64329-53d3-46b4-9b05-53d7e27e5f1b)

Attempted: python27Packages.keyutils, python36Packages.keyutils

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.5, pytest-3.6.2, py-1.5.3, pluggy-0.6.0
rootdir: /build/source, inifile: setup.cfg
collected 9 items

test/keyutils_test.py .........                                          [100%]

=========================== 9 passed in 1.61 seconds ===========================
/nix/store/xd4p82552wwmdliv2qv9a6xfb3a0k1zj-python2.7-keyutils-0.5
/nix/store/lcmrp2hjdjzhy9lg0m57hbv93wj4dsj5-python3.6-keyutils-0.5
```
