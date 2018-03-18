From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spass: make gcc dependency explicit
Date: Sun, 18 Mar 2018 17:24:32 +0000
Message-ID: <37165.c374019232@nixpkgs.nixlore.dev>
In-Reply-To: <37165@nixpkgs.nixlore.dev>
References: <37165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37165#issuecomment-374019232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37165&attempt_id=86cbb329-5c33-4788-89bf-968e758f499d)

Attempted: spass

Partial log (click to expand)
```
top.c: In function 'top_GetBestSplitLiterals':
top.c:548:11: warning: variable 'Atom' set but not used [-Wunused-but-set-variable]
   TERM    Atom;
           ^~~~
installing
post-installation fixup
strip is /nix/store/7yql2shjp9v78d5s6p264367np5zbl35-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l71rs438b1albap4g5b7pipzig0g892m-spass-3.9/bin
patching script interpreter paths in /nix/store/l71rs438b1albap4g5b7pipzig0g892m-spass-3.9
/nix/store/l71rs438b1albap4g5b7pipzig0g892m-spass-3.9
```
