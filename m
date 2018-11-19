From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.9 -> 3.4.10
Date: Mon, 19 Nov 2018 08:38:09 +0000
Message-ID: <50688.c439811938@nixpkgs.nixlore.dev>
In-Reply-To: <50688@nixpkgs.nixlore.dev>
References: <50688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50688#issuecomment-439811938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50688&attempt_id=83e30e4c-5bdf-4824-834e-5fc3d12cdb1d)

Attempted: neo4j

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zi6plldkv8rmllnbnq1qs48dalq9nars-neo4j-3.4.10/bin
patching script interpreter paths in /nix/store/zi6plldkv8rmllnbnq1qs48dalq9nars-neo4j-3.4.10
/nix/store/zi6plldkv8rmllnbnq1qs48dalq9nars-neo4j-3.4.10/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/zi6plldkv8rmllnbnq1qs48dalq9nars-neo4j-3.4.10/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/zi6plldkv8rmllnbnq1qs48dalq9nars-neo4j-3.4.10/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/zi6plldkv8rmllnbnq1qs48dalq9nars-neo4j-3.4.10/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/zi6plldkv8rmllnbnq1qs48dalq9nars-neo4j-3.4.10/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/zi6plldkv8rmllnbnq1qs48dalq9nars-neo4j-3.4.10...
/nix/store/zi6plldkv8rmllnbnq1qs48dalq9nars-neo4j-3.4.10
```
