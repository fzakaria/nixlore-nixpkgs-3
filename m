From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.8 -> 3.4.9
Date: Sat, 27 Oct 2018 05:20:21 +0000
Message-ID: <49212.c433592179@nixpkgs.nixlore.dev>
In-Reply-To: <49212@nixpkgs.nixlore.dev>
References: <49212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49212#issuecomment-433592179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49212&attempt_id=ec569827-b11f-4e87-a2d6-7d727de1d000)

Attempted: neo4j

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pzgck137k24iz34vca4lf8szf4az3ipg-neo4j-3.4.9/bin
patching script interpreter paths in /nix/store/pzgck137k24iz34vca4lf8szf4az3ipg-neo4j-3.4.9
/nix/store/pzgck137k24iz34vca4lf8szf4az3ipg-neo4j-3.4.9/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/pzgck137k24iz34vca4lf8szf4az3ipg-neo4j-3.4.9/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/pzgck137k24iz34vca4lf8szf4az3ipg-neo4j-3.4.9/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/pzgck137k24iz34vca4lf8szf4az3ipg-neo4j-3.4.9/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/pzgck137k24iz34vca4lf8szf4az3ipg-neo4j-3.4.9/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/pzgck137k24iz34vca4lf8szf4az3ipg-neo4j-3.4.9...
/nix/store/pzgck137k24iz34vca4lf8szf4az3ipg-neo4j-3.4.9
```
