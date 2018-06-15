From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-forecastio: init at 1.4.0
Date: Fri, 15 Jun 2018 00:51:34 +0000
Message-ID: <42052.c397481343@nixpkgs.nixlore.dev>
In-Reply-To: <42052@nixpkgs.nixlore.dev>
References: <42052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42052#issuecomment-397481343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42052&attempt_id=6d466128-51c9-43e2-8059-ebb6ffe95662)

Attempted: python2.pkgs.python-forecastio, python3.pkgs.python-forecastio

Partial log (click to expand)
```
requests/status_codes.py                                    8      0   100%
requests/structures.py                                     40     19    52%
requests/utils.py                                         400    336    16%
six.py                                                    450    210    53%
---------------------------------------------------------------------------
TOTAL                                                   29011  21509    26%
----------------------------------------------------------------------
Ran 0 tests in 0.272s

OK
```
