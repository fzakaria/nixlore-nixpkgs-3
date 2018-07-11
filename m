From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aws-adfs: init at 0.12.0
Date: Wed, 11 Jul 2018 20:36:04 +0000
Message-ID: <43383.c404301320@nixpkgs.nixlore.dev>
In-Reply-To: <43383@nixpkgs.nixlore.dev>
References: <43383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43383#issuecomment-404301320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43383&attempt_id=4e7cc4da-df01-40cc-b624-a5ecd2535d8c)

Attempted: python36Packages.aws-adfs, python27Packages.aws-adfs

Partial log (click to expand)
```
Reading https://pypi.org/simple/coverage/
Download error on https://pypi.org/simple/coverage/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't retrieve index page for 'coverage'
Scanning index of all packages (this may take a while)
Reading https://pypi.org/simple/
Download error on https://pypi.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for coverage<4
error: Could not find suitable distribution for Requirement.parse('coverage<4')
builder for ‘/nix/store/8lw3v5a4n1yarrhgr8cwm1cs4zj7csjn-python3.6-aws-adfs-0.12.0.drv’ failed with exit code 1
error: build of ‘/nix/store/8lw3v5a4n1yarrhgr8cwm1cs4zj7csjn-python3.6-aws-adfs-0.12.0.drv’, ‘/nix/store/v39xn10wcsg5dmv1fz6zgfhfflp92jcj-python2.7-aws-adfs-0.12.0.drv’ failed
```
