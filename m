From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.63.0 -> 0.64.0
Date: Tue, 08 May 2018 16:59:19 +0000
Message-ID: <39742.c387471136@nixpkgs.nixlore.dev>
In-Reply-To: <39742@nixpkgs.nixlore.dev>
References: <39742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39742#issuecomment-387471136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39742&attempt_id=42f5610a-c35f-4270-8dd6-a691ee79c939)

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
builder for '/nix/store/m4l1z6j0a2mb0flq6dppkk96dsr70y6w-texlive-bin-2017.drv' failed with exit code 2
error: build of '/nix/store/m4l1z6j0a2mb0flq6dppkk96dsr70y6w-texlive-bin-2017.drv' failed
```
