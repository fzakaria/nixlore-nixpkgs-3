From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.2 -> 2.6.3
Date: Thu, 15 Mar 2018 04:44:44 +0000
Message-ID: <37065.c373259412@nixpkgs.nixlore.dev>
In-Reply-To: <37065@nixpkgs.nixlore.dev>
References: <37065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37065#issuecomment-373259412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37065&attempt_id=db9ee25c-c635-49c8-a284-64f98ed9e889)

Attempted: lynis

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0vqqxzsgg9fq8fm5pllqjbzyp13r9lnf-lynis-2.6.3/bin
patching script interpreter paths in /nix/store/0vqqxzsgg9fq8fm5pllqjbzyp13r9lnf-lynis-2.6.3
/nix/store/0vqqxzsgg9fq8fm5pllqjbzyp13r9lnf-lynis-2.6.3/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/0vqqxzsgg9fq8fm5pllqjbzyp13r9lnf-lynis-2.6.3
```
