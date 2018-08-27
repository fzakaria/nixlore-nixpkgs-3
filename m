From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pex: 1.2.7 -> 1.4.5
Date: Mon, 27 Aug 2018 12:46:04 +0000
Message-ID: <45497.c416214742@nixpkgs.nixlore.dev>
In-Reply-To: <45497@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497#issuecomment-416214742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45497&attempt_id=cd6e676f-6795-4e90-8688-45fffc4cfefe)

Attempted: pythonPackages.pex, python3Packages.pex

Partial log (click to expand)
```
Reading https://pypi.org/simple/pytest/
Download error on https://pypi.org/simple/pytest/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't find index page for 'pytest' (maybe misspelled?)
Scanning index of all packages (this may take a while)
Reading https://pypi.org/simple/
Download error on https://pypi.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for pytest
error: Could not find suitable distribution for Requirement.parse('pytest')
builder for '/nix/store/7j76m6x2l1r6942adavm7c6ry73q4fil-python3.6-pex-1.4.5.drv' failed with exit code 1
error: build of '/nix/store/7j76m6x2l1r6942adavm7c6ry73q4fil-python3.6-pex-1.4.5.drv', '/nix/store/kbvirbswfdhjjffmhx8dzmwf65cmwk8z-python2.7-pex-1.4.5.drv' failed
```
