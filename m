From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: init at 3.0.3
Date: Sun, 28 Jan 2018 21:32:05 +0000
Message-ID: <34361.r92066502@nixpkgs.nixlore.dev>
In-Reply-To: <34361@nixpkgs.nixlore.dev>
References: <34361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34361#pullrequestreview-92066502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34361)

Partial log (click to expand)
```
Reading https://pypi.python.org/simple/pytest/
Download error on https://pypi.python.org/simple/pytest/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't find index page for 'pytest' (maybe misspelled?)
Scanning index of all packages (this may take a while)
Reading https://pypi.python.org/simple/
Download error on https://pypi.python.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for pytest
error: Could not find suitable distribution for Requirement.parse('pytest')
builder for '/nix/store/x9d6ixwmqna3f35mg4irq6vwkms1apbc-doitlive-3.0.3.drv' failed with exit code 1
error: build of '/nix/store/x9d6ixwmqna3f35mg4irq6vwkms1apbc-doitlive-3.0.3.drv' failed
```
