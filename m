From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.3.2 -> 3.3.4
Date: Mon, 26 Mar 2018 01:54:05 +0000
Message-ID: <37832.c376024672@nixpkgs.nixlore.dev>
In-Reply-To: <37832@nixpkgs.nixlore.dev>
References: <37832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37832#issuecomment-376024672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37832&attempt_id=efea56a9-67d4-4d06-a445-26731024c0e8)

Attempted: neo4j

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v4i8v03mk3bcz96hdiz86v16c18kpiz4-neo4j-3.3.4/bin
patching script interpreter paths in /nix/store/v4i8v03mk3bcz96hdiz86v16c18kpiz4-neo4j-3.3.4
/nix/store/v4i8v03mk3bcz96hdiz86v16c18kpiz4-neo4j-3.3.4/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/v4i8v03mk3bcz96hdiz86v16c18kpiz4-neo4j-3.3.4/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/v4i8v03mk3bcz96hdiz86v16c18kpiz4-neo4j-3.3.4/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/v4i8v03mk3bcz96hdiz86v16c18kpiz4-neo4j-3.3.4/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/v4i8v03mk3bcz96hdiz86v16c18kpiz4-neo4j-3.3.4/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/v4i8v03mk3bcz96hdiz86v16c18kpiz4-neo4j-3.3.4
```
