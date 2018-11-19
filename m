From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysqltuner: 1.6.18 -> 1.7.13
Date: Mon, 19 Nov 2018 08:43:23 +0000
Message-ID: <50689.c439813271@nixpkgs.nixlore.dev>
In-Reply-To: <50689@nixpkgs.nixlore.dev>
References: <50689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50689#issuecomment-439813271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50689&attempt_id=45cd9aa9-e2ab-4dc1-b579-265d1f9c3139)

Attempted: mysqltuner

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c2pwi5y9vrwqab2zya4y3384ghmlkgpz-mysqltuner-1.7.13
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c2pwi5y9vrwqab2zya4y3384ghmlkgpz-mysqltuner-1.7.13/bin
patching script interpreter paths in /nix/store/c2pwi5y9vrwqab2zya4y3384ghmlkgpz-mysqltuner-1.7.13
/nix/store/c2pwi5y9vrwqab2zya4y3384ghmlkgpz-mysqltuner-1.7.13/bin/mysqltuner: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/c2pwi5y9vrwqab2zya4y3384ghmlkgpz-mysqltuner-1.7.13...
/nix/store/c2pwi5y9vrwqab2zya4y3384ghmlkgpz-mysqltuner-1.7.13
```
