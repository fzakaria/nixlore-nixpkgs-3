From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.0 -> 3.4.1
Date: Tue, 19 Jun 2018 12:30:28 +0000
Message-ID: <42228.c398381816@nixpkgs.nixlore.dev>
In-Reply-To: <42228@nixpkgs.nixlore.dev>
References: <42228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42228#issuecomment-398381816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42228&attempt_id=37ecc4c1-c169-424d-9fd5-453cc9112ddc)

Attempted: neo4j

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qbl7frgxx7x1ccpjqirr6s5kbgw3si24-neo4j-3.4.1/bin
patching script interpreter paths in /nix/store/qbl7frgxx7x1ccpjqirr6s5kbgw3si24-neo4j-3.4.1
/nix/store/qbl7frgxx7x1ccpjqirr6s5kbgw3si24-neo4j-3.4.1/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/qbl7frgxx7x1ccpjqirr6s5kbgw3si24-neo4j-3.4.1/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/qbl7frgxx7x1ccpjqirr6s5kbgw3si24-neo4j-3.4.1/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/qbl7frgxx7x1ccpjqirr6s5kbgw3si24-neo4j-3.4.1/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/qbl7frgxx7x1ccpjqirr6s5kbgw3si24-neo4j-3.4.1/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/qbl7frgxx7x1ccpjqirr6s5kbgw3si24-neo4j-3.4.1
```
