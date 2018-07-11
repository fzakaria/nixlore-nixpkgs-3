From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: 3.6.1 -> 3.6.2
Date: Wed, 11 Jul 2018 09:56:54 +0000
Message-ID: <43335.c404113626@nixpkgs.nixlore.dev>
In-Reply-To: <43335@nixpkgs.nixlore.dev>
References: <43335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43335#issuecomment-404113626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43335&attempt_id=86a1e191-5dae-42fa-8af9-7e8c4a5273be)

Attempted: liquibase

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q83b6qiixb3xm0w37msdzj15xq3rb83s-liquibase-3.6.2
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q83b6qiixb3xm0w37msdzj15xq3rb83s-liquibase-3.6.2/lib  /nix/store/q83b6qiixb3xm0w37msdzj15xq3rb83s-liquibase-3.6.2/bin
patching script interpreter paths in /nix/store/q83b6qiixb3xm0w37msdzj15xq3rb83s-liquibase-3.6.2
/nix/store/q83b6qiixb3xm0w37msdzj15xq3rb83s-liquibase-3.6.2/bin/liquibase: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/q83b6qiixb3xm0w37msdzj15xq3rb83s-liquibase-3.6.2...
/nix/store/q83b6qiixb3xm0w37msdzj15xq3rb83s-liquibase-3.6.2
```
