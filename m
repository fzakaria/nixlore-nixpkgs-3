From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Mon, 27 Aug 2018 09:38:11 +0000
Message-ID: <45644.c416172444@nixpkgs.nixlore.dev>
In-Reply-To: <45644@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#issuecomment-416172444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45644&attempt_id=dea56ee1-8088-4934-aed4-fa32023e2a6f)

Attempted: python3Packages.backports_shutil_which

Partial log (click to expand)
```
running install tests
============================= test session starts ==============================
platform linux -- Python 3.6.6, pytest-3.6.3, py-1.5.4, pluggy-0.6.0
rootdir: /build/backports.shutil_which-3.5.1, inifile:
collected 2 items

test/test_which.py ..                                                    [100%]

=========================== 2 passed in 0.06 seconds ===========================
/nix/store/qpdyvfbqdsj62fwq55vjnim3441c6blg-python3.6-backports.shutil_which-3.5.1
```
