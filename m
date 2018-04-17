From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adr-tools: init at 2.1.0
Date: Tue, 17 Apr 2018 07:21:15 +0000
Message-ID: <39014.c381875381@nixpkgs.nixlore.dev>
In-Reply-To: <39014@nixpkgs.nixlore.dev>
References: <39014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39014#issuecomment-381875381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39014&attempt_id=d39f5c5b-9f31-4a85-9fa7-12732766592b)

Attempted: adr-tools

Partial log (click to expand)
```
TEST: must-provide-a-title-when-creating-new-adr
if adr new							if adr new
then								then
    echo ERROR: should have failed				    echo ERROR: should have failed
fi								fi
/build/source/tests/must-provide-a-title-when-creating-new-ad |	ERROR: no title given
make: *** [Makefile:9: build/tests/must-provide-a-title-when-creating-new-adr.diff] Error 1
make: *** Deleting file 'build/tests/must-provide-a-title-when-creating-new-adr.diff'
builder for '/nix/store/xb0fz7q00a6lkxdlflp95v3dvd8k4ci3-adr-tools-2.1.0.drv' failed with exit code 2
error: build of '/nix/store/xb0fz7q00a6lkxdlflp95v3dvd8k4ci3-adr-tools-2.1.0.drv' failed
```
