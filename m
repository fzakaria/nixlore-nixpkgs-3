From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180922 -> 20181022
Date: Fri, 26 Oct 2018 21:05:38 +0000
Message-ID: <49193.c433543272@nixpkgs.nixlore.dev>
In-Reply-To: <49193@nixpkgs.nixlore.dev>
References: <49193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49193#issuecomment-433543272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49193&attempt_id=8680b98a-756f-4452-8a60-a9ef76af1274)

Attempted: parallel

Partial log (click to expand)
```
/nix/store/ncgx8pab00g8k1vz5yd14jmcz89c1xyd-parallel-20181022/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/ncgx8pab00g8k1vz5yd14jmcz89c1xyd-parallel-20181022/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/ncgx8pab00g8k1vz5yd14jmcz89c1xyd-parallel-20181022/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
/nix/store/ncgx8pab00g8k1vz5yd14jmcz89c1xyd-parallel-20181022/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
/nix/store/ncgx8pab00g8k1vz5yd14jmcz89c1xyd-parallel-20181022/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/ncgx8pab00g8k1vz5yd14jmcz89c1xyd-parallel-20181022/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/ncgx8pab00g8k1vz5yd14jmcz89c1xyd-parallel-20181022/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl -w"
/nix/store/ncgx8pab00g8k1vz5yd14jmcz89c1xyd-parallel-20181022/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/ncgx8pab00g8k1vz5yd14jmcz89c1xyd-parallel-20181022...
/nix/store/ncgx8pab00g8k1vz5yd14jmcz89c1xyd-parallel-20181022
```
