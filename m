From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pew: fix build
Date: Sun, 25 Nov 2018 23:23:08 +0000
Message-ID: <51051.c441483351@nixpkgs.nixlore.dev>
In-Reply-To: <51051@nixpkgs.nixlore.dev>
References: <51051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51051#issuecomment-441483351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51051&attempt_id=e3779267-14f7-4b78-9172-31b6e32ee2db)

Attempted: pew

Partial log (click to expand)
```
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '*~' found under directory 'pew'
writing manifest file 'pew.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/f3377ag4m9lxpv9payliwf2c7hnbjl4j-pew-1.1.2
```
