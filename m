From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.1 -> 3.4.5
Date: Fri, 17 Aug 2018 05:02:04 +0000
Message-ID: <45187.c413758263@nixpkgs.nixlore.dev>
In-Reply-To: <45187@nixpkgs.nixlore.dev>
References: <45187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45187#issuecomment-413758263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45187&attempt_id=d2587a91-82d4-4d61-83e3-09659af88305)

Attempted: neo4j

Partial log (click to expand)
```
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/alva2lcdvnvk0zv4m7jq2lygak12vk84-neo4j-3.4.5/bin
patching script interpreter paths in /nix/store/alva2lcdvnvk0zv4m7jq2lygak12vk84-neo4j-3.4.5
/nix/store/alva2lcdvnvk0zv4m7jq2lygak12vk84-neo4j-3.4.5/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/alva2lcdvnvk0zv4m7jq2lygak12vk84-neo4j-3.4.5/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/alva2lcdvnvk0zv4m7jq2lygak12vk84-neo4j-3.4.5/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/alva2lcdvnvk0zv4m7jq2lygak12vk84-neo4j-3.4.5/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/alva2lcdvnvk0zv4m7jq2lygak12vk84-neo4j-3.4.5/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/alva2lcdvnvk0zv4m7jq2lygak12vk84-neo4j-3.4.5...
/nix/store/alva2lcdvnvk0zv4m7jq2lygak12vk84-neo4j-3.4.5
```
