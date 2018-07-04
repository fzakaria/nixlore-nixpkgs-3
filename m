From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.keyutils: fix build
Date: Wed, 04 Jul 2018 22:30:05 +0000
Message-ID: <42950.c402567287@nixpkgs.nixlore.dev>
In-Reply-To: <42950@nixpkgs.nixlore.dev>
References: <42950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42950#issuecomment-402567287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42950&attempt_id=c2b1e06c-c30a-4632-8e44-0e27c8159e9a)

Attempted: python27Packages.keyutils, python36Packages.keyutils

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.5, pytest-3.6.2, py-1.5.3, pluggy-0.6.0
rootdir: /build/source, inifile: setup.cfg
collected 9 items

test/keyutils_test.py .........                                          [100%]

=========================== 9 passed in 1.65 seconds ===========================
/nix/store/5ca5sngrywagwgs5w0i9pfmiq1l0ah8r-python2.7-keyutils-0.5
/nix/store/lwg7hj4i1wl0k1g5a58h68xkmc6wx51j-python3.6-keyutils-0.5
```
