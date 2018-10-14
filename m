From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.7 -> 3.4.8
Date: Sun, 14 Oct 2018 10:35:55 +0000
Message-ID: <48385.c429615129@nixpkgs.nixlore.dev>
In-Reply-To: <48385@nixpkgs.nixlore.dev>
References: <48385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48385#issuecomment-429615129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48385&attempt_id=fe96ea9c-2c59-45b6-a6c0-4070c344d2e8)

Attempted: neo4j

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nz20qxyzkpl5xj0890p24fjb9slr65nq-neo4j-3.4.8/bin
patching script interpreter paths in /nix/store/nz20qxyzkpl5xj0890p24fjb9slr65nq-neo4j-3.4.8
/nix/store/nz20qxyzkpl5xj0890p24fjb9slr65nq-neo4j-3.4.8/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/bash"
/nix/store/nz20qxyzkpl5xj0890p24fjb9slr65nq-neo4j-3.4.8/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/bash"
/nix/store/nz20qxyzkpl5xj0890p24fjb9slr65nq-neo4j-3.4.8/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/bash"
/nix/store/nz20qxyzkpl5xj0890p24fjb9slr65nq-neo4j-3.4.8/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/bash"
/nix/store/nz20qxyzkpl5xj0890p24fjb9slr65nq-neo4j-3.4.8/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/bash"
/nix/store/nz20qxyzkpl5xj0890p24fjb9slr65nq-neo4j-3.4.8
```
