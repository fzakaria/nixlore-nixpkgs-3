From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ydiff: init at 1.1
Date: Sun, 19 Aug 2018 22:03:38 +0000
Message-ID: <45323.c414159192@nixpkgs.nixlore.dev>
In-Reply-To: <45323@nixpkgs.nixlore.dev>
References: <45323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45323#issuecomment-414159192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45323&attempt_id=111f9044-6efa-410a-a0eb-753a0c36c01e)

Attempted: ydiff

Partial log (click to expand)
```
---------------------------------------------------
tests/test_ydiff.py     427     34    92%   82, 258-293, 800-802, 821-828, 831-835, 838-842
ydiff.py                482     97    80%   35-37, 41-42, 319, 322-326, 329-337, 361-362, 401, 407, 481, 560-561, 568-576, 634-655, 718-734, 739-743, 748-750, 756-758, 765, 773, 780-790, 814-815, 861-863, 868-872, 874-879, 890-903, 907
---------------------------------------------------
TOTAL                   909    131    86%
tests/regression.sh
make: tests/regression.sh: Command not found
make: *** [Makefile:42: reg] Error 127
builder for '/nix/store/lhgayg740x129cwncm4zxh6xsd6lvpns-ydiff-1.1.drv' failed with exit code 2
error: build of '/nix/store/lhgayg740x129cwncm4zxh6xsd6lvpns-ydiff-1.1.drv' failed
```
