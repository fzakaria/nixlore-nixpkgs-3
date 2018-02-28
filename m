From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.1.2 -> 3.3.2
Date: Wed, 28 Feb 2018 02:10:56 +0000
Message-ID: <35917.c369096547@nixpkgs.nixlore.dev>
In-Reply-To: <35917@nixpkgs.nixlore.dev>
References: <35917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35917#issuecomment-369096547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35917&attempt_id=cd9a3d79-1be6-4fb5-9088-3eccf5e9af02)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h7gmk2gjradg84isbn8hpb05cirpkind-neo4j-3.3.2/bin 
patching script interpreter paths in /nix/store/h7gmk2gjradg84isbn8hpb05cirpkind-neo4j-3.3.2
/nix/store/h7gmk2gjradg84isbn8hpb05cirpkind-neo4j-3.3.2/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/h7gmk2gjradg84isbn8hpb05cirpkind-neo4j-3.3.2/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/h7gmk2gjradg84isbn8hpb05cirpkind-neo4j-3.3.2/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/h7gmk2gjradg84isbn8hpb05cirpkind-neo4j-3.3.2/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/h7gmk2gjradg84isbn8hpb05cirpkind-neo4j-3.3.2/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-neo4j-3.3.2.drv-0 in /nix/store/h7gmk2gjradg84isbn8hpb05cirpkind-neo4j-3.3.2...
/nix/store/h7gmk2gjradg84isbn8hpb05cirpkind-neo4j-3.3.2
```
