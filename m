From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Tue, 27 Feb 2018 11:06:34 +0000
Message-ID: <35569.c368836184@nixpkgs.nixlore.dev>
In-Reply-To: <35569@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#issuecomment-368836184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35569&attempt_id=45bb26bf-53cc-4328-934e-cc131a2e43f6)

Partial log (click to expand)
```
Reading https://pypi.python.org/simple/coverage/
Download error on https://pypi.python.org/simple/coverage/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't find index page for 'coverage' (maybe misspelled?)
Scanning index of all packages (this may take a while)
Reading https://pypi.python.org/simple/
Download error on https://pypi.python.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for coverage
error: Could not find suitable distribution for Requirement.parse('coverage')
builder for ‘/nix/store/j7pxlzzvp0i9r6r7y7l884qvckzms4w6-diceware-0.9.3.drv’ failed with exit code 1
error: build of ‘/nix/store/j7pxlzzvp0i9r6r7y7l884qvckzms4w6-diceware-0.9.3.drv’ failed
```
