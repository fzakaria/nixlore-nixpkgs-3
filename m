From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pex: 1.2.7 -> 1.4.5
Date: Mon, 27 Aug 2018 12:46:39 +0000
Message-ID: <45497.c416214871@nixpkgs.nixlore.dev>
In-Reply-To: <45497@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497#issuecomment-416214871
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45497&attempt_id=cbc52c84-09f9-447b-85b7-f1ae82b3a5bc)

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
builder for '/nix/store/m4rnfxhryrd36ccsih9sqmd7hg1cn3f4-python3.6-pex-1.4.5.drv' failed with exit code 1
error: build of '/nix/store/24xkcyzzxnkj4d81404c5bqngw5dvlw0-python2.7-pex-1.4.5.drv', '/nix/store/m4rnfxhryrd36ccsih9sqmd7hg1cn3f4-python3.6-pex-1.4.5.drv' failed
```
