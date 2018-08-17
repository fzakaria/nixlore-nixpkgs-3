From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.1 -> 3.4.5
Date: Fri, 17 Aug 2018 05:07:30 +0000
Message-ID: <45187.c413758897@nixpkgs.nixlore.dev>
In-Reply-To: <45187@nixpkgs.nixlore.dev>
References: <45187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45187#issuecomment-413758897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45187&attempt_id=be6c270f-d5d4-4de6-a400-8ada582b36a0)

Attempted: neo4j

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kp204phh169rw61ixgg3pki89jvcqzxw-neo4j-3.4.5/bin
patching script interpreter paths in /nix/store/kp204phh169rw61ixgg3pki89jvcqzxw-neo4j-3.4.5
/nix/store/kp204phh169rw61ixgg3pki89jvcqzxw-neo4j-3.4.5/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/kp204phh169rw61ixgg3pki89jvcqzxw-neo4j-3.4.5/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/kp204phh169rw61ixgg3pki89jvcqzxw-neo4j-3.4.5/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/kp204phh169rw61ixgg3pki89jvcqzxw-neo4j-3.4.5/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/kp204phh169rw61ixgg3pki89jvcqzxw-neo4j-3.4.5/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/kp204phh169rw61ixgg3pki89jvcqzxw-neo4j-3.4.5
```
