From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20170722 -> 20171022
Date: Sat, 04 Nov 2017 16:41:56 +0000
Message-ID: <31237.r74259840@nixpkgs.nixlore.dev>
In-Reply-To: <31237@nixpkgs.nixlore.dev>
References: <31237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31237#pullrequestreview-74259840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Success for system: x86_64-linux

```
patching script interpreter paths in /nix/store/608dyznfsy5h4q6wcybmqakjbwj9l1sp-parallel-20171022
/nix/store/608dyznfsy5h4q6wcybmqakjbwj9l1sp-parallel-20171022/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/yz8pw4d7gg2r24m7q2ss3g8mv55vf76b-perl-5.24.3/bin/perl -w"
/nix/store/608dyznfsy5h4q6wcybmqakjbwj9l1sp-parallel-20171022/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/yz8pw4d7gg2r24m7q2ss3g8mv55vf76b-perl-5.24.3/bin/perl"
/nix/store/608dyznfsy5h4q6wcybmqakjbwj9l1sp-parallel-20171022/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/yz8pw4d7gg2r24m7q2ss3g8mv55vf76b-perl-5.24.3/bin/perl -w"
/nix/store/608dyznfsy5h4q6wcybmqakjbwj9l1sp-parallel-20171022/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/4sp0sc2wxas7213x59smrwhliqmhc5yk-bash-4.4-p12/bin/bash"
/nix/store/608dyznfsy5h4q6wcybmqakjbwj9l1sp-parallel-20171022/bin/env_parallel: interpreter directive changed from "/bin/bash" to "/nix/store/4sp0sc2wxas7213x59smrwhliqmhc5yk-bash-4.4-p12/bin/bash"
/nix/store/608dyznfsy5h4q6wcybmqakjbwj9l1sp-parallel-20171022/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/yz8pw4d7gg2r24m7q2ss3g8mv55vf76b-perl-5.24.3/bin/perl"
/nix/store/608dyznfsy5h4q6wcybmqakjbwj9l1sp-parallel-20171022/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/4sp0sc2wxas7213x59smrwhliqmhc5yk-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-parallel-20171022.drv-0 in /nix/store/608dyznfsy5h4q6wcybmqakjbwj9l1sp-parallel-20171022...
/nix/store/608dyznfsy5h4q6wcybmqakjbwj9l1sp-parallel-20171022
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
