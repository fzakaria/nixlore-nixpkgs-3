From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.3.2 -> 3.3.4
Date: Mon, 26 Mar 2018 01:52:26 +0000
Message-ID: <37832.c376024458@nixpkgs.nixlore.dev>
In-Reply-To: <37832@nixpkgs.nixlore.dev>
References: <37832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37832#issuecomment-376024458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37832&attempt_id=d4365a6e-6e23-4b8b-9175-a76a0a4ae89d)

Attempted: neo4j

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0bhkc4izw67ngb058qv7xipypcxnp4jl-neo4j-3.3.4/bin
patching script interpreter paths in /nix/store/0bhkc4izw67ngb058qv7xipypcxnp4jl-neo4j-3.3.4
/nix/store/0bhkc4izw67ngb058qv7xipypcxnp4jl-neo4j-3.3.4/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/0bhkc4izw67ngb058qv7xipypcxnp4jl-neo4j-3.3.4/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/0bhkc4izw67ngb058qv7xipypcxnp4jl-neo4j-3.3.4/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/0bhkc4izw67ngb058qv7xipypcxnp4jl-neo4j-3.3.4/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/0bhkc4izw67ngb058qv7xipypcxnp4jl-neo4j-3.3.4/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-neo4j-3.3.4.drv-0 in /nix/store/0bhkc4izw67ngb058qv7xipypcxnp4jl-neo4j-3.3.4...
/nix/store/0bhkc4izw67ngb058qv7xipypcxnp4jl-neo4j-3.3.4
```
