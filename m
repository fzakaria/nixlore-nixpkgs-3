From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-forecastio: init at 1.4.0
Date: Fri, 15 Jun 2018 00:51:33 +0000
Message-ID: <42052.c397481341@nixpkgs.nixlore.dev>
In-Reply-To: <42052@nixpkgs.nixlore.dev>
References: <42052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42052#issuecomment-397481341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42052&attempt_id=96d8c9d0-0741-44ea-b56d-50227b054edd)

Attempted: python2.pkgs.python-forecastio, python3.pkgs.python-forecastio

Partial log (click to expand)
```
forecastio/__init__.py                                      1      0   100%
forecastio/api.py                                          25     18    28%
forecastio/models.py                                       85     61    28%
forecastio/utils.py                                         9      3    67%
---------------------------------------------------------------------------
TOTAL                                                   29175  21648    26%
----------------------------------------------------------------------
Ran 0 tests in 0.214s

OK
```
