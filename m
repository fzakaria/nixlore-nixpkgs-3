From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.9 -> 3.4.10
Date: Mon, 19 Nov 2018 08:37:59 +0000
Message-ID: <50688.c439811890@nixpkgs.nixlore.dev>
In-Reply-To: <50688@nixpkgs.nixlore.dev>
References: <50688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50688#issuecomment-439811890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50688&attempt_id=2f7d4741-8980-45d5-92af-3d595581ad5f)

Attempted: neo4j

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ka8icwafbi0qpwidwc9am3j62rsg4i4p-neo4j-3.4.10/bin
patching script interpreter paths in /nix/store/ka8icwafbi0qpwidwc9am3j62rsg4i4p-neo4j-3.4.10
/nix/store/ka8icwafbi0qpwidwc9am3j62rsg4i4p-neo4j-3.4.10/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/ka8icwafbi0qpwidwc9am3j62rsg4i4p-neo4j-3.4.10/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/ka8icwafbi0qpwidwc9am3j62rsg4i4p-neo4j-3.4.10/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/ka8icwafbi0qpwidwc9am3j62rsg4i4p-neo4j-3.4.10/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/ka8icwafbi0qpwidwc9am3j62rsg4i4p-neo4j-3.4.10/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/ka8icwafbi0qpwidwc9am3j62rsg4i4p-neo4j-3.4.10
```
