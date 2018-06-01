From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.3.4 -> 3.4.0
Date: Fri, 01 Jun 2018 10:16:11 +0000
Message-ID: <41338.c393837981@nixpkgs.nixlore.dev>
In-Reply-To: <41338@nixpkgs.nixlore.dev>
References: <41338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41338#issuecomment-393837981
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41338&attempt_id=c9b66b1f-8ccc-4343-8965-6c2482141cb4)

Attempted: neo4j

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zsnhki3qdx2crqqcpkz5741rz6h2qpjf-neo4j-3.4.0/bin
patching script interpreter paths in /nix/store/zsnhki3qdx2crqqcpkz5741rz6h2qpjf-neo4j-3.4.0
/nix/store/zsnhki3qdx2crqqcpkz5741rz6h2qpjf-neo4j-3.4.0/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/zsnhki3qdx2crqqcpkz5741rz6h2qpjf-neo4j-3.4.0/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/zsnhki3qdx2crqqcpkz5741rz6h2qpjf-neo4j-3.4.0/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/zsnhki3qdx2crqqcpkz5741rz6h2qpjf-neo4j-3.4.0/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/zsnhki3qdx2crqqcpkz5741rz6h2qpjf-neo4j-3.4.0/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/zsnhki3qdx2crqqcpkz5741rz6h2qpjf-neo4j-3.4.0
```
