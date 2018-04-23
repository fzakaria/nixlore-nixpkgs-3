From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: cleanup expression
Date: Mon, 23 Apr 2018 00:12:19 +0000
Message-ID: <39351.c383423308@nixpkgs.nixlore.dev>
In-Reply-To: <39351@nixpkgs.nixlore.dev>
References: <39351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39351#issuecomment-383423308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39351&attempt_id=ac3da087-1855-480c-b739-339f0f5ab5a8)

Attempted: calc

Partial log (click to expand)
```
installed /nix/store/ad5lqzrway8fk15vp4fr9yda9njnr4cf-calc-2.12.6.6/include/have_rusage.h
installed /nix/store/ad5lqzrway8fk15vp4fr9yda9njnr4cf-calc-2.12.6.6/include/have_strdup.h
installed /nix/store/ad5lqzrway8fk15vp4fr9yda9njnr4cf-calc-2.12.6.6/include/have_unused.h
installed /nix/store/ad5lqzrway8fk15vp4fr9yda9njnr4cf-calc-2.12.6.6/share/man/man1/calc.1
post-installation fixup
gzipping man pages under /nix/store/ad5lqzrway8fk15vp4fr9yda9njnr4cf-calc-2.12.6.6/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ad5lqzrway8fk15vp4fr9yda9njnr4cf-calc-2.12.6.6/lib  /nix/store/ad5lqzrway8fk15vp4fr9yda9njnr4cf-calc-2.12.6.6/bin
patching script interpreter paths in /nix/store/ad5lqzrway8fk15vp4fr9yda9njnr4cf-calc-2.12.6.6
/nix/store/ad5lqzrway8fk15vp4fr9yda9njnr4cf-calc-2.12.6.6
```
