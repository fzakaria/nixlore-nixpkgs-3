From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Wed, 08 Aug 2018 20:44:03 +0000
Message-ID: <44657.c411545842@nixpkgs.nixlore.dev>
In-Reply-To: <44657@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#issuecomment-411545842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44657&attempt_id=67e4f6d8-bd19-48e8-bb53-59939dfd8481)

Attempted: python2.pkgs.distributed, python3.pkgs.distributed

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rplfrxvynrzr52fvlh84n2alflm0n9i8-python2.7-pytest-timeout-1.3.1/lib
patching script interpreter paths in /nix/store/rplfrxvynrzr52fvlh84n2alflm0n9i8-python2.7-pytest-timeout-1.3.1
running install tests
============================= test session starts ==============================
platform darwin -- Python 2.7.15, pytest-3.6.3, py-1.5.4, pluggy-0.6.0
rootdir: /private/tmp/nix-build-python2.7-pytest-timeout-1.3.1.drv-0/pytest-timeout-1.3.1, inifile: tox.ini
plugins: timeout-1.3.1
collected 35 items

[31;1merror:[0m unexpected end-of-file
```
