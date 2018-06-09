From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ansiconv: init at 1.0.0
Date: Sat, 09 Jun 2018 03:04:08 +0000
Message-ID: <41681.c395934831@nixpkgs.nixlore.dev>
In-Reply-To: <41681@nixpkgs.nixlore.dev>
References: <41681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41681#issuecomment-395934831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41681&attempt_id=a3509a9b-6994-4d3d-bc32-f53f1166d007)

Attempted: python2.pkgs.ansiconv, python3.pkgs.ansiconv

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.5, pytest-3.5.1, py-1.5.3, pluggy-0.6.0
rootdir: /build/source, inifile:
collected 11 items

test/test_ansiconv.py ...........                                        [100%]

========================== 11 passed in 0.16 seconds ===========================
/nix/store/zd55xvsaxcvyqbkav10kyzns2qnwm84d-python2.7-ansiconv-1.0.0
/nix/store/15xl5z7lw85lm2aixig8425nrbfhniln-python3.6-ansiconv-1.0.0
```
