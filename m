From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-docx: init at 0.8.6
Date: Wed, 11 Apr 2018 05:38:51 +0000
Message-ID: <38722.c380333371@nixpkgs.nixlore.dev>
In-Reply-To: <38722@nixpkgs.nixlore.dev>
References: <38722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38722#issuecomment-380333371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38722&attempt_id=17d85b55-9904-48cf-9cd6-3d7042129e84)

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
builder for '/nix/store/dimjbvxwszqizm73l14wprfhcg6akls6-python3.6-python-docx-0.8.6.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/dimjbvxwszqizm73l14wprfhcg6akls6-python3.6-python-docx-0.8.6.drv' failed
```
