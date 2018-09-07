From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.5 -> 3.4.6
Date: Fri, 07 Sep 2018 00:33:35 +0000
Message-ID: <46244.c419283650@nixpkgs.nixlore.dev>
In-Reply-To: <46244@nixpkgs.nixlore.dev>
References: <46244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46244#issuecomment-419283650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46244&attempt_id=b7c39e12-5843-4328-9e7f-0f1a5d6ba369)

Attempted: neo4j

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8gjdbyrcab3qy4fxkdif09qix905snl-neo4j-3.4.6/bin
patching script interpreter paths in /nix/store/d8gjdbyrcab3qy4fxkdif09qix905snl-neo4j-3.4.6
/nix/store/d8gjdbyrcab3qy4fxkdif09qix905snl-neo4j-3.4.6/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/d8gjdbyrcab3qy4fxkdif09qix905snl-neo4j-3.4.6/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/d8gjdbyrcab3qy4fxkdif09qix905snl-neo4j-3.4.6/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/d8gjdbyrcab3qy4fxkdif09qix905snl-neo4j-3.4.6/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/d8gjdbyrcab3qy4fxkdif09qix905snl-neo4j-3.4.6/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/d8gjdbyrcab3qy4fxkdif09qix905snl-neo4j-3.4.6...
/nix/store/d8gjdbyrcab3qy4fxkdif09qix905snl-neo4j-3.4.6
```
