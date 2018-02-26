From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool: 2.1 -> 2.2.1
Date: Mon, 26 Feb 2018 06:45:25 +0000
Message-ID: <35633.c368405613@nixpkgs.nixlore.dev>
In-Reply-To: <35633@nixpkgs.nixlore.dev>
References: <35633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35633#issuecomment-368405613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35633&attempt_id=adc0a75d-09a2-4504-88f8-b223f87f53ed)

Partial log (click to expand)
```
Reading https://pypi.python.org/simple/flake8-import-order/
Download error on https://pypi.python.org/simple/flake8-import-order/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't find index page for 'flake8-import-order' (maybe misspelled?)
Scanning index of all packages (this may take a while)
Reading https://pypi.python.org/simple/
Download error on https://pypi.python.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for flake8-import-order
error: Could not find suitable distribution for Requirement.parse('flake8-import-order')
builder for '/nix/store/cm4jss717scgn27yf7jp4kbhr10fcz5h-esptool-2.2.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/cm4jss717scgn27yf7jp4kbhr10fcz5h-esptool-2.2.1.drv' failed
```
