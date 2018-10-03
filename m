From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.6 -> 3.4.7
Date: Wed, 03 Oct 2018 13:06:07 +0000
Message-ID: <47753.c426630271@nixpkgs.nixlore.dev>
In-Reply-To: <47753@nixpkgs.nixlore.dev>
References: <47753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47753#issuecomment-426630271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47753&attempt_id=f4dc2be4-0d30-4c86-8760-e92ba57314fa)

Attempted: neo4j

Partial log (click to expand)
```
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r3qv8pnsfq80vp01vsddr9s6k8if6ii3-neo4j-3.4.7/bin
patching script interpreter paths in /nix/store/r3qv8pnsfq80vp01vsddr9s6k8if6ii3-neo4j-3.4.7
/nix/store/r3qv8pnsfq80vp01vsddr9s6k8if6ii3-neo4j-3.4.7/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/r3qv8pnsfq80vp01vsddr9s6k8if6ii3-neo4j-3.4.7/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/r3qv8pnsfq80vp01vsddr9s6k8if6ii3-neo4j-3.4.7/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/r3qv8pnsfq80vp01vsddr9s6k8if6ii3-neo4j-3.4.7/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/r3qv8pnsfq80vp01vsddr9s6k8if6ii3-neo4j-3.4.7/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/r3qv8pnsfq80vp01vsddr9s6k8if6ii3-neo4j-3.4.7...
/nix/store/r3qv8pnsfq80vp01vsddr9s6k8if6ii3-neo4j-3.4.7
```
