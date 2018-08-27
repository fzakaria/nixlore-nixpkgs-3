From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pex: 1.2.7 -> 1.4.5
Date: Mon, 27 Aug 2018 17:11:12 +0000
Message-ID: <45497.c416297302@nixpkgs.nixlore.dev>
In-Reply-To: <45497@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497#issuecomment-416297302
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45497&attempt_id=db0e0d6c-590e-4b33-961d-729cdc6d437a)

Attempted: pythonPackages.pex, python3Packages.pex

Partial log (click to expand)
```
Reading https://pypi.org/simple/twitter.common.dirutil/
Download error on https://pypi.org/simple/twitter.common.dirutil/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't find index page for 'twitter.common.dirutil' (maybe misspelled?)
Scanning index of all packages (this may take a while)
Reading https://pypi.org/simple/
Download error on https://pypi.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for twitter.common.dirutil<0.4.0,>=0.3.1
error: Could not find suitable distribution for Requirement.parse('twitter.common.dirutil<0.4.0,>=0.3.1')
builder for '/nix/store/7h3k3y90hywx49s8xdn89pkxqszhxgby-python3.6-pex-1.4.5.drv' failed with exit code 1
error: build of '/nix/store/7h3k3y90hywx49s8xdn89pkxqszhxgby-python3.6-pex-1.4.5.drv', '/nix/store/kw8hpc3pviqwlb0rwp68nw4sdw435qb5-python2.7-pex-1.4.5.drv' failed
```
