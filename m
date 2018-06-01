From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.3.4 -> 3.4.0
Date: Fri, 01 Jun 2018 10:16:21 +0000
Message-ID: <41338.c393838019@nixpkgs.nixlore.dev>
In-Reply-To: <41338@nixpkgs.nixlore.dev>
References: <41338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41338#issuecomment-393838019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41338&attempt_id=4ae504ec-eb32-4444-a113-741e76a1ac08)

Attempted: neo4j

Partial log (click to expand)
```
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zx8r3kdqcgsc0ngcnnrw1hcnlx770n31-neo4j-3.4.0/bin
patching script interpreter paths in /nix/store/zx8r3kdqcgsc0ngcnnrw1hcnlx770n31-neo4j-3.4.0
/nix/store/zx8r3kdqcgsc0ngcnnrw1hcnlx770n31-neo4j-3.4.0/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/zx8r3kdqcgsc0ngcnnrw1hcnlx770n31-neo4j-3.4.0/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/zx8r3kdqcgsc0ngcnnrw1hcnlx770n31-neo4j-3.4.0/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/zx8r3kdqcgsc0ngcnnrw1hcnlx770n31-neo4j-3.4.0/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/zx8r3kdqcgsc0ngcnnrw1hcnlx770n31-neo4j-3.4.0/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/zx8r3kdqcgsc0ngcnnrw1hcnlx770n31-neo4j-3.4.0...
/nix/store/zx8r3kdqcgsc0ngcnnrw1hcnlx770n31-neo4j-3.4.0
```
