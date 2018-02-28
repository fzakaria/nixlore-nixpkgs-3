From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.1.2 -> 3.3.2
Date: Wed, 28 Feb 2018 02:10:35 +0000
Message-ID: <35917.c369096481@nixpkgs.nixlore.dev>
In-Reply-To: <35917@nixpkgs.nixlore.dev>
References: <35917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35917#issuecomment-369096481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35917&attempt_id=995a0804-c73e-478c-9373-6316698b5252)

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vmm51lp8akaz7y0yjfp7cwwaw4nndd13-neo4j-3.3.2/bin
patching script interpreter paths in /nix/store/vmm51lp8akaz7y0yjfp7cwwaw4nndd13-neo4j-3.3.2
/nix/store/vmm51lp8akaz7y0yjfp7cwwaw4nndd13-neo4j-3.3.2/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/vmm51lp8akaz7y0yjfp7cwwaw4nndd13-neo4j-3.3.2/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/vmm51lp8akaz7y0yjfp7cwwaw4nndd13-neo4j-3.3.2/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/vmm51lp8akaz7y0yjfp7cwwaw4nndd13-neo4j-3.3.2/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/vmm51lp8akaz7y0yjfp7cwwaw4nndd13-neo4j-3.3.2/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/vmm51lp8akaz7y0yjfp7cwwaw4nndd13-neo4j-3.3.2
```
