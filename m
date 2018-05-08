From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.63.0 -> 0.64.0
Date: Tue, 08 May 2018 19:39:59 +0000
Message-ID: <39742.c387518498@nixpkgs.nixlore.dev>
In-Reply-To: <39742@nixpkgs.nixlore.dev>
References: <39742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39742#issuecomment-387518498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39742&attempt_id=477e5af4-67ab-4508-b3a4-2ff7f8b8326f)

Attempted: texlive.bin.core

Partial log (click to expand)
```
make[4]: Leaving directory '/build/texlive-20170524-source/WorkDir/texk/web2c'
make[3]: *** [Makefile:3820: all] Error 2
make[3]: Leaving directory '/build/texlive-20170524-source/WorkDir/texk/web2c'
make[2]: *** [Makefile:906: recurse] Error 1
make[2]: Leaving directory '/build/texlive-20170524-source/WorkDir/texk'
make[1]: *** [Makefile:486: all-recursive] Error 1
make[1]: Leaving directory '/build/texlive-20170524-source/WorkDir/texk'
make: *** [Makefile:575: all-recursive] Error 1
builder for '/nix/store/jw6s11956yypc4xkmxkc3cl4nbfz4xzx-texlive-bin-2017.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/jw6s11956yypc4xkmxkc3cl4nbfz4xzx-texlive-bin-2017.drv' failed
```
