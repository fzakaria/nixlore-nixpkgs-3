From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.6 -> 3.4.7
Date: Wed, 03 Oct 2018 13:05:36 +0000
Message-ID: <47753.c426630121@nixpkgs.nixlore.dev>
In-Reply-To: <47753@nixpkgs.nixlore.dev>
References: <47753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47753#issuecomment-426630121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47753&attempt_id=8595300c-5e76-4fde-980b-54297a9387c6)

Attempted: neo4j

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4hr46dblvhql1l34fwglmgm9v5lhsym9-neo4j-3.4.7/bin
patching script interpreter paths in /nix/store/4hr46dblvhql1l34fwglmgm9v5lhsym9-neo4j-3.4.7
/nix/store/4hr46dblvhql1l34fwglmgm9v5lhsym9-neo4j-3.4.7/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/4hr46dblvhql1l34fwglmgm9v5lhsym9-neo4j-3.4.7/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/4hr46dblvhql1l34fwglmgm9v5lhsym9-neo4j-3.4.7/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/4hr46dblvhql1l34fwglmgm9v5lhsym9-neo4j-3.4.7/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/4hr46dblvhql1l34fwglmgm9v5lhsym9-neo4j-3.4.7/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/4hr46dblvhql1l34fwglmgm9v5lhsym9-neo4j-3.4.7
```
