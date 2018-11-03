From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 4.10.3 -> 7.5.0, refactor service to reflect major changes in version bump
Date: Sat, 03 Nov 2018 15:44:19 +0000
Message-ID: <49283.c435597515@nixpkgs.nixlore.dev>
In-Reply-To: <49283@nixpkgs.nixlore.dev>
References: <49283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49283#issuecomment-435597515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49283&attempt_id=47fa2dc5-4a01-4e5f-b59b-594961bda2d9)

Attempted: solr

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/d2kgqgl08navv2npc2fw2p5s55lcbq61-solr-7.5.0/bin
patching script interpreter paths in /nix/store/d2kgqgl08navv2npc2fw2p5s55lcbq61-solr-7.5.0
/nix/store/d2kgqgl08navv2npc2fw2p5s55lcbq61-solr-7.5.0/server/scripts/cloud-scripts/snapshotscli.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/d2kgqgl08navv2npc2fw2p5s55lcbq61-solr-7.5.0/server/scripts/cloud-scripts/zkcli.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/d2kgqgl08navv2npc2fw2p5s55lcbq61-solr-7.5.0/bin/.post-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/d2kgqgl08navv2npc2fw2p5s55lcbq61-solr-7.5.0/bin/.solr-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/d2kgqgl08navv2npc2fw2p5s55lcbq61-solr-7.5.0/example/exampledocs/test_utf8.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/d2kgqgl08navv2npc2fw2p5s55lcbq61-solr-7.5.0/contrib/prometheus-exporter/bin/solr-exporter: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/d2kgqgl08navv2npc2fw2p5s55lcbq61-solr-7.5.0...
/nix/store/d2kgqgl08navv2npc2fw2p5s55lcbq61-solr-7.5.0
```
