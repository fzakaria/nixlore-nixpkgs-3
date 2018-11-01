From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump: pythonPackages.simanneal, fastjet, herwig
Date: Thu, 01 Nov 2018 02:19:19 +0000
Message-ID: <49573.c434908799@nixpkgs.nixlore.dev>
In-Reply-To: <49573@nixpkgs.nixlore.dev>
References: <49573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49573#issuecomment-434908799
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49573&attempt_id=e9ddb49a-b634-4730-83b7-6bd876aaeb6f)

Attempted: python2Packages.simanneal, python3Packages.simanneal, fastjet, herwig

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/source, inifile:
collected 4 items

tests/test_anneal.py ....                                                [100%]

=========================== 4 passed in 1.87 seconds ===========================
pytestcachePhase
error: build of '/nix/store/ldsgagpg8ww885a5ga08br8a08931sq3-herwig-7.1.4.drv', '/nix/store/lnj74dig2snxa1cggkxdjwhc82hi7z6g-fastjet-3.3.2.drv' failed
```
