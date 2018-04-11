From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-docx: init at 0.8.6
Date: Wed, 11 Apr 2018 05:39:16 +0000
Message-ID: <38722.c380333430@nixpkgs.nixlore.dev>
In-Reply-To: <38722@nixpkgs.nixlore.dev>
References: <38722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38722#issuecomment-380333430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38722&attempt_id=d74c78ab-fb6b-408e-81c5-2e895d3dab2f)

Attempted: python3.pkgs.python-docx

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
builder for '/nix/store/dwp9vg65yjwsxw4qsr2kdgg8hqac5rq3-python3.6-python-docx-0.8.6.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/dwp9vg65yjwsxw4qsr2kdgg8hqac5rq3-python3.6-python-docx-0.8.6.drv' failed
```
