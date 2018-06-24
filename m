From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.10.4 -> 1.10.5
Date: Sun, 24 Jun 2018 06:48:34 +0000
Message-ID: <42498.c399733931@nixpkgs.nixlore.dev>
In-Reply-To: <42498@nixpkgs.nixlore.dev>
References: <42498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42498#issuecomment-399733931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42498&attempt_id=a63d2f0f-2e6a-44df-85aa-ebb4468c384f)

Attempted: kubernetes

Partial log (click to expand)
```
/nix/store/idyrmbqnd5xqwvsxybc5bwgc5db7a4zg-parallel-20180622/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/idyrmbqnd5xqwvsxybc5bwgc5db7a4zg-parallel-20180622/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/idyrmbqnd5xqwvsxybc5bwgc5db7a4zg-parallel-20180622/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/206145946rz9hjqyvldq5ka927d4934s-perl-5.24.3/bin/perl -w"
/nix/store/idyrmbqnd5xqwvsxybc5bwgc5db7a4zg-parallel-20180622/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/206145946rz9hjqyvldq5ka927d4934s-perl-5.24.3/bin/perl"
/nix/store/idyrmbqnd5xqwvsxybc5bwgc5db7a4zg-parallel-20180622/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/idyrmbqnd5xqwvsxybc5bwgc5db7a4zg-parallel-20180622/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/206145946rz9hjqyvldq5ka927d4934s-perl-5.24.3/bin/perl -w"
cannot build derivation '/nix/store/x3nnc5cbxg60w06kvpi4vafx3bx1m1yw-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1g5bziykzcns3n2v91y0sg1rx0nj8i8q-go-bindata-20151023-a0ff256.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/31cvwpziiwv13vjdakr472mrk2bp0vzr-kubernetes-1.10.5.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/31cvwpziiwv13vjdakr472mrk2bp0vzr-kubernetes-1.10.5.drv' failed
```
