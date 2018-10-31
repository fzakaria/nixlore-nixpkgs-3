From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 4.10.3 -> 7.5.0, refactor service to reflect major changes in version bump
Date: Wed, 31 Oct 2018 13:20:54 +0000
Message-ID: <49283.c434683814@nixpkgs.nixlore.dev>
In-Reply-To: <49283@nixpkgs.nixlore.dev>
References: <49283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49283#issuecomment-434683814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49283&attempt_id=88a4d72c-f65f-470c-8526-1124cf1a5e8a)

Attempted: solr

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/8lmj2yjns5cpgjcdxckxia1jgf96xw8m-solr-7.5.0/bin
patching script interpreter paths in /nix/store/8lmj2yjns5cpgjcdxckxia1jgf96xw8m-solr-7.5.0
/nix/store/8lmj2yjns5cpgjcdxckxia1jgf96xw8m-solr-7.5.0/server/scripts/cloud-scripts/zkcli.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/8lmj2yjns5cpgjcdxckxia1jgf96xw8m-solr-7.5.0/server/scripts/cloud-scripts/snapshotscli.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/8lmj2yjns5cpgjcdxckxia1jgf96xw8m-solr-7.5.0/example/exampledocs/test_utf8.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/8lmj2yjns5cpgjcdxckxia1jgf96xw8m-solr-7.5.0/contrib/prometheus-exporter/bin/solr-exporter: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/8lmj2yjns5cpgjcdxckxia1jgf96xw8m-solr-7.5.0/bin/.post-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/8lmj2yjns5cpgjcdxckxia1jgf96xw8m-solr-7.5.0/bin/.solr-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/8lmj2yjns5cpgjcdxckxia1jgf96xw8m-solr-7.5.0...
/nix/store/8lmj2yjns5cpgjcdxckxia1jgf96xw8m-solr-7.5.0
```
