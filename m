From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.7 -> 3.4.8
Date: Sun, 14 Oct 2018 10:36:12 +0000
Message-ID: <48385.c429615238@nixpkgs.nixlore.dev>
In-Reply-To: <48385@nixpkgs.nixlore.dev>
References: <48385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48385#issuecomment-429615238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48385&attempt_id=00920b76-653e-4de4-ae21-fae7a19489c4)

Attempted: neo4j

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wkyg8ba2qcwbwm42pdinzfvk8halp28i-neo4j-3.4.8/bin
patching script interpreter paths in /nix/store/wkyg8ba2qcwbwm42pdinzfvk8halp28i-neo4j-3.4.8
/nix/store/wkyg8ba2qcwbwm42pdinzfvk8halp28i-neo4j-3.4.8/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/wkyg8ba2qcwbwm42pdinzfvk8halp28i-neo4j-3.4.8/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/wkyg8ba2qcwbwm42pdinzfvk8halp28i-neo4j-3.4.8/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/wkyg8ba2qcwbwm42pdinzfvk8halp28i-neo4j-3.4.8/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/wkyg8ba2qcwbwm42pdinzfvk8halp28i-neo4j-3.4.8/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wkyg8ba2qcwbwm42pdinzfvk8halp28i-neo4j-3.4.8...
/nix/store/wkyg8ba2qcwbwm42pdinzfvk8halp28i-neo4j-3.4.8
```
