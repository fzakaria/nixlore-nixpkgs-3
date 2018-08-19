From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ydiff: init at 1.1
Date: Sun, 19 Aug 2018 21:36:50 +0000
Message-ID: <45323.c414157709@nixpkgs.nixlore.dev>
In-Reply-To: <45323@nixpkgs.nixlore.dev>
References: <45323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45323#issuecomment-414157709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45323&attempt_id=53a3a79f-da27-4314-bdaf-d1f8bdf7523e)

Attempted: ydiff

Partial log (click to expand)
```
---------------------------------------------------
tests/test_ydiff.py     427     34    92%   80, 258-293, 800-802, 821-828, 831-835, 838-842
ydiff.py                482     96    80%   35-37, 319, 322-326, 329-337, 361-362, 401, 407, 481, 560-561, 568-576, 634-655, 718-734, 739-743, 748-750, 756-758, 770-773, 780-790, 814-815, 861-863, 868-872, 874-879, 890-903, 907
---------------------------------------------------
TOTAL                   909    130    86%
PYTHON=python3 tests/regression.sh
/bin/sh: tests/regression.sh: not found
make: *** [Makefile:45: reg3] Error 127
builder for '/nix/store/2f4p2zfv551nyl8pcwkxfqdm16zb0v15-ydiff-1.1.drv' failed with exit code 2
error: build of '/nix/store/2f4p2zfv551nyl8pcwkxfqdm16zb0v15-ydiff-1.1.drv' failed
```
