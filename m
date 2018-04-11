From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: 3.5.5 -> 3.6.0
Date: Wed, 11 Apr 2018 02:11:38 +0000
Message-ID: <38710.c380303868@nixpkgs.nixlore.dev>
In-Reply-To: <38710@nixpkgs.nixlore.dev>
References: <38710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38710#issuecomment-380303868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38710&attempt_id=22a76892-3070-4d0d-94e2-fe5d3a70ade7)

Attempted: liquibase

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v0ln491na8p8r2lssfxah1gyhs0wcmsc-liquibase-3.6.0
strip is /nix/store/sfh1pwkz226kj57q8q9g63p9hwv53340-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v0ln491na8p8r2lssfxah1gyhs0wcmsc-liquibase-3.6.0/lib  /nix/store/v0ln491na8p8r2lssfxah1gyhs0wcmsc-liquibase-3.6.0/bin
patching script interpreter paths in /nix/store/v0ln491na8p8r2lssfxah1gyhs0wcmsc-liquibase-3.6.0
/nix/store/v0ln491na8p8r2lssfxah1gyhs0wcmsc-liquibase-3.6.0/bin/liquibase: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fg1s5amakn3w817xig75mmxgziahnva2-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/v0ln491na8p8r2lssfxah1gyhs0wcmsc-liquibase-3.6.0...
/nix/store/v0ln491na8p8r2lssfxah1gyhs0wcmsc-liquibase-3.6.0
```
