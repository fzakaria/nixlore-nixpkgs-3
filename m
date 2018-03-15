From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: Enable building on Darwin
Date: Thu, 15 Mar 2018 00:54:48 +0000
Message-ID: <37046.c373224310@nixpkgs.nixlore.dev>
In-Reply-To: <37046@nixpkgs.nixlore.dev>
References: <37046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37046#issuecomment-373224310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37046&attempt_id=b040eca3-c0ff-4ffa-b054-012e6c2ce501)

Attempted: python.pkgs.xgboost, python3.pkgs.xgboost

Partial log (click to expand)
```
warning: no previously-included files matching '*.a' found anywhere in distribution
warning: no previously-included files matching '*.pyo' found anywhere in distribution
warning: no previously-included files matching '*.pyc' found anywhere in distribution
writing manifest file 'xgboost.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
```
