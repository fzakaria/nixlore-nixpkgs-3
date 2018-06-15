From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-forecastio: init at 1.4.0
Date: Fri, 15 Jun 2018 02:15:21 +0000
Message-ID: <42052.c397493266@nixpkgs.nixlore.dev>
In-Reply-To: <42052@nixpkgs.nixlore.dev>
References: <42052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42052#issuecomment-397493266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42052&attempt_id=c4b0402d-caab-48e9-b8cc-39a18bf1aed2)

Attempted: python2.pkgs.python-forecastio, python3.pkgs.python-forecastio

Partial log (click to expand)
```
requests/sessions.py                                      270    219    19%
requests/status_codes.py                                    8      0   100%
requests/structures.py                                     40     19    52%
requests/utils.py                                         400    336    16%
---------------------------------------------------------------------------
TOTAL                                                   29011  21509    26%
----------------------------------------------------------------------
Ran 0 tests in 0.968s

OK
```
