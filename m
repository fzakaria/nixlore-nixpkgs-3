From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcenter: init at 0.5.0
Date: Thu, 22 Nov 2018 08:21:50 +0000
Message-ID: <49267.c440948991@nixpkgs.nixlore.dev>
In-Reply-To: <49267@nixpkgs.nixlore.dev>
References: <49267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49267#issuecomment-440948991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49267&attempt_id=2af944bb-4db2-4879-91fc-7257f3f26dea)

Attempted: pgcenter

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jmg8j73faj8xrx3jnl65m8l48jcb4300-pgcenter-0.5.0-bin
shrinking /nix/store/jmg8j73faj8xrx3jnl65m8l48jcb4300-pgcenter-0.5.0-bin/bin/pgcenter-ef671b5
shrinking /nix/store/jmg8j73faj8xrx3jnl65m8l48jcb4300-pgcenter-0.5.0-bin/bin/pgcenter
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jmg8j73faj8xrx3jnl65m8l48jcb4300-pgcenter-0.5.0-bin/bin
patching script interpreter paths in /nix/store/jmg8j73faj8xrx3jnl65m8l48jcb4300-pgcenter-0.5.0-bin
checking for references to /build in /nix/store/jmg8j73faj8xrx3jnl65m8l48jcb4300-pgcenter-0.5.0-bin...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
/nix/store/jmg8j73faj8xrx3jnl65m8l48jcb4300-pgcenter-0.5.0-bin
```
