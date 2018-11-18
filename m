From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twa: 1.6.0 -> 1.6.2
Date: Sun, 18 Nov 2018 08:01:30 +0000
Message-ID: <50552.c439674755@nixpkgs.nixlore.dev>
In-Reply-To: <50552@nixpkgs.nixlore.dev>
References: <50552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50552#issuecomment-439674755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50552&attempt_id=df24a385-b2d5-445c-aa76-1b41e1d21a8e)

Attempted: twa

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/9cc2j8ilxadgr4hiv8sjkd9l6mf0kr4m-twa-1.6.2/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9cc2j8ilxadgr4hiv8sjkd9l6mf0kr4m-twa-1.6.2/bin
patching script interpreter paths in /nix/store/9cc2j8ilxadgr4hiv8sjkd9l6mf0kr4m-twa-1.6.2
/nix/store/9cc2j8ilxadgr4hiv8sjkd9l6mf0kr4m-twa-1.6.2/bin/.twa-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/9cc2j8ilxadgr4hiv8sjkd9l6mf0kr4m-twa-1.6.2/bin/tscore: interpreter directive changed from "/usr/bin/awk -f" to "/nix/store/f6s445jvnwfnpba2faxj16r8ak4pif6b-gawk-4.2.1/bin/awk -f"
/nix/store/9cc2j8ilxadgr4hiv8sjkd9l6mf0kr4m-twa-1.6.2
```
