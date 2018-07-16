From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.parsy: init at 1.2.0
Date: Mon, 16 Jul 2018 18:48:31 +0000
Message-ID: <43631.c405342920@nixpkgs.nixlore.dev>
In-Reply-To: <43631@nixpkgs.nixlore.dev>
References: <43631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43631#issuecomment-405342920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43631&attempt_id=abdcf5fa-ffa5-4346-b2a7-284d3b8ee60f)

Attempted: python3Packages.parsy

The following builds were skipped because they don't evaluate on x86_64-darwin: pythonPackages.parsy

Partial log (click to expand)
```
platform darwin -- Python 3.6.5, pytest-3.6.2, py-1.5.3, pluggy-0.6.0
rootdir: /private/tmp/nix-build-python3.6-parsy-1.2.0.drv-0/parsy-1.2.0, inifile:
collected 67 items

test/test_parsy.py ..................................................... [ 79%]
.........                                                                [ 92%]
test/test_sexpr.py .....                                                 [100%]

========================== 67 passed in 0.26 seconds ===========================
/nix/store/jyc7gbh3npf7kr8vpjdc2rsrg42rr7y3-python3.6-parsy-1.2.0
```
