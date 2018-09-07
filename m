From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.5 -> 3.4.6
Date: Fri, 07 Sep 2018 00:33:41 +0000
Message-ID: <46244.c419283668@nixpkgs.nixlore.dev>
In-Reply-To: <46244@nixpkgs.nixlore.dev>
References: <46244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46244#issuecomment-419283668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46244&attempt_id=67f3685f-51ee-4e71-9a29-1168be07dc2f)

Attempted: neo4j

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/608ffirgi67dgkhdl9v7162pppbrmsda-neo4j-3.4.6/bin
patching script interpreter paths in /nix/store/608ffirgi67dgkhdl9v7162pppbrmsda-neo4j-3.4.6
/nix/store/608ffirgi67dgkhdl9v7162pppbrmsda-neo4j-3.4.6/share/neo4j/bin/cypher-shell: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/608ffirgi67dgkhdl9v7162pppbrmsda-neo4j-3.4.6/share/neo4j/bin/neo4j: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/608ffirgi67dgkhdl9v7162pppbrmsda-neo4j-3.4.6/share/neo4j/bin/neo4j-admin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/608ffirgi67dgkhdl9v7162pppbrmsda-neo4j-3.4.6/share/neo4j/bin/neo4j-import: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/608ffirgi67dgkhdl9v7162pppbrmsda-neo4j-3.4.6/share/neo4j/bin/neo4j-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/608ffirgi67dgkhdl9v7162pppbrmsda-neo4j-3.4.6
```
