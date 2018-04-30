From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: 3.6.0 -> 3.6.1
Date: Mon, 30 Apr 2018 21:30:38 +0000
Message-ID: <39754.c385534902@nixpkgs.nixlore.dev>
In-Reply-To: <39754@nixpkgs.nixlore.dev>
References: <39754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39754#issuecomment-385534902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39754&attempt_id=88b6b59d-d1e6-4fb8-bee7-d59679dfe143)

Attempted: liquibase

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ixxrj7jdxzc0mwmbff8ya8r8yg2i8p4f-liquibase-3.6.1/lib  /nix/store/ixxrj7jdxzc0mwmbff8ya8r8yg2i8p4f-liquibase-3.6.1/bin
patching script interpreter paths in /nix/store/ixxrj7jdxzc0mwmbff8ya8r8yg2i8p4f-liquibase-3.6.1
/nix/store/ixxrj7jdxzc0mwmbff8ya8r8yg2i8p4f-liquibase-3.6.1/bin/liquibase: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/ixxrj7jdxzc0mwmbff8ya8r8yg2i8p4f-liquibase-3.6.1
```
