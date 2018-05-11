From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mail-parser: init at 3.3.1
Date: Fri, 11 May 2018 16:36:41 +0000
Message-ID: <40353.c388417227@nixpkgs.nixlore.dev>
In-Reply-To: <40353@nixpkgs.nixlore.dev>
References: <40353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40353#issuecomment-388417227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40353&attempt_id=8426c7b4-1245-425f-8f94-cc0d1f0e97bc)

Attempted: python2.pkgs.mail-parser, python3.pkgs.mail-parser

Partial log (click to expand)
```
reading manifest file 'mail_parser.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'mail_parser.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
[31;1merror:[0m build of '/nix/store/2mg5y87yr3js3p8lza05y097pqlxsrj5-python3.6-mail-parser-3.3.1.drv' failed
```
