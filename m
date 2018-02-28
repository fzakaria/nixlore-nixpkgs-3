From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RDY] pythonPackages.cmd2: 0.7.7 -> 0.8.0
Date: Wed, 28 Feb 2018 19:33:14 +0000
Message-ID: <35162.c369356032@nixpkgs.nixlore.dev>
In-Reply-To: <35162@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162#issuecomment-369356032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35162&attempt_id=88365bbc-dff9-4e0a-8173-603eaa3cc41f)

Partial log (click to expand)
```
checking for references to /build in /nix/store/b8b9fgjb919ksv5c1bfm9sjp6fg659bi-python2.7-cmd2-0.8.0...
running install tests
============================= test session starts ==============================
platform linux2 -- Python 2.7.14, pytest-3.4.0, py-1.5.2, pluggy-0.6.0
rootdir: /build/source, inifile: tox.ini
collected 235 items

tests/test_argparse.py ..................                                [  7%]
building of '/nix/store/hjw0b679n93j9q6chhwsx5vd320x85gz-python2.7-cmd2-0.8.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/hjw0b679n93j9q6chhwsx5vd320x85gz-python2.7-cmd2-0.8.0.drv' failed
```
