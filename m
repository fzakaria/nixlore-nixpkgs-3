From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.typeguard: fix builds by applying utf-8 locales
Date: Wed, 19 Sep 2018 14:12:54 +0000
Message-ID: <46895.c422819764@nixpkgs.nixlore.dev>
In-Reply-To: <46895@nixpkgs.nixlore.dev>
References: <46895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46895#issuecomment-422819764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46895&attempt_id=4b46a797-ffe8-4559-9dbf-dba4b320f597)

Attempted: python3.pkgs.typeguard

Partial log (click to expand)
```
platform darwin -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /private/tmp/nix-build-python3.6-typeguard-2.2.2.drv-0/typeguard-2.2.2, inifile: setup.cfg
collected 124 items

tests/test_typeguard.py ................................................ [ 38%]
........................................................................ [ 96%]
....                                                                     [100%]

========================== 124 passed in 0.67 seconds ==========================
/nix/store/25scfvzixk6xkfwl4p8mq3n0q5lbgg08-python3.6-typeguard-2.2.2
```
