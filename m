From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: 3.6.1 -> 3.6.2
Date: Wed, 11 Jul 2018 09:56:55 +0000
Message-ID: <43335.c404113637@nixpkgs.nixlore.dev>
In-Reply-To: <43335@nixpkgs.nixlore.dev>
References: <43335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43335#issuecomment-404113637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43335&attempt_id=416abb23-eed0-4be0-9f63-d428f117d486)

Attempted: liquibase

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qs5d5xccr78041bf4932sfcz13bxygyn-liquibase-3.6.2/lib  /nix/store/qs5d5xccr78041bf4932sfcz13bxygyn-liquibase-3.6.2/bin
patching script interpreter paths in /nix/store/qs5d5xccr78041bf4932sfcz13bxygyn-liquibase-3.6.2
/nix/store/qs5d5xccr78041bf4932sfcz13bxygyn-liquibase-3.6.2/bin/liquibase: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/qs5d5xccr78041bf4932sfcz13bxygyn-liquibase-3.6.2
```
