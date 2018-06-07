From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.Tensorflow: fix dependencies
Date: Thu, 07 Jun 2018 16:25:23 +0000
Message-ID: <41628.c395482305@nixpkgs.nixlore.dev>
In-Reply-To: <41628@nixpkgs.nixlore.dev>
References: <41628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41628#issuecomment-395482305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41628&attempt_id=f01e1647-fc1e-42ed-9fa8-6d9ffec822ba)

Attempted: python2.pkgs.gast, python3.pkgs.gast

Partial log (click to expand)
```
Reading https://pypi.python.org/simple/astunparse/
Download error on https://pypi.python.org/simple/astunparse/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't find index page for 'astunparse' (maybe misspelled?)
Scanning index of all packages (this may take a while)
Reading https://pypi.python.org/simple/
Download error on https://pypi.python.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for astunparse
error: Could not find suitable distribution for Requirement.parse('astunparse')
builder for '/nix/store/gks50mwknlq2as466735ys5j6gfavq1i-python3.6-gast-0.2.0.drv' failed with exit code 1
error: build of '/nix/store/c1yd04sqs4f99r1z8zczwx0y23zlnrmn-python2.7-gast-0.2.0.drv', '/nix/store/gks50mwknlq2as466735ys5j6gfavq1i-python3.6-gast-0.2.0.drv' failed
```
