From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.8 -> 3.4.9
Date: Sat, 27 Oct 2018 05:20:25 +0000
Message-ID: <49212.c433592187@nixpkgs.nixlore.dev>
In-Reply-To: <49212@nixpkgs.nixlore.dev>
References: <49212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49212#issuecomment-433592187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49212&attempt_id=f12dadd5-c029-4987-bd80-8195aa349e0a)

Attempted: neo4j

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dx4sqiv7db1v4bcq6nr5w08hbxzq32bv-neo4j-3.4.9/bin
patching script interpreter paths in /nix/store/dx4sqiv7db1v4bcq6nr5w08hbxzq32bv-neo4j-3.4.9
/nix/store/dx4sqiv7db1v4bcq6nr5w08hbxzq32bv-neo4j-3.4.9/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/dx4sqiv7db1v4bcq6nr5w08hbxzq32bv-neo4j-3.4.9/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/dx4sqiv7db1v4bcq6nr5w08hbxzq32bv-neo4j-3.4.9/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/dx4sqiv7db1v4bcq6nr5w08hbxzq32bv-neo4j-3.4.9/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/dx4sqiv7db1v4bcq6nr5w08hbxzq32bv-neo4j-3.4.9/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/dx4sqiv7db1v4bcq6nr5w08hbxzq32bv-neo4j-3.4.9
```
