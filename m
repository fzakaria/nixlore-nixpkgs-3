From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180322 -> 20180422
Date: Mon, 23 Apr 2018 18:18:05 +0000
Message-ID: <39378.c383672792@nixpkgs.nixlore.dev>
In-Reply-To: <39378@nixpkgs.nixlore.dev>
References: <39378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39378#issuecomment-383672792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39378&attempt_id=74a14f56-8fed-482a-a7c3-eec2a890f70d)

Attempted: parallel

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/8w5hqbhxag9wh6il27mcw2ipm31s049b-parallel-20180422
/nix/store/8w5hqbhxag9wh6il27mcw2ipm31s049b-parallel-20180422/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/lizm7q36j5sf5524bw9gsykflv9i2l7z-perl-5.24.3/bin/perl"
/nix/store/8w5hqbhxag9wh6il27mcw2ipm31s049b-parallel-20180422/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/8w5hqbhxag9wh6il27mcw2ipm31s049b-parallel-20180422/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/8w5hqbhxag9wh6il27mcw2ipm31s049b-parallel-20180422/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/8w5hqbhxag9wh6il27mcw2ipm31s049b-parallel-20180422/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/lizm7q36j5sf5524bw9gsykflv9i2l7z-perl-5.24.3/bin/perl -w"
/nix/store/8w5hqbhxag9wh6il27mcw2ipm31s049b-parallel-20180422/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/lizm7q36j5sf5524bw9gsykflv9i2l7z-perl-5.24.3/bin/perl"
/nix/store/8w5hqbhxag9wh6il27mcw2ipm31s049b-parallel-20180422/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/8w5hqbhxag9wh6il27mcw2ipm31s049b-parallel-20180422/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/lizm7q36j5sf5524bw9gsykflv9i2l7z-perl-5.24.3/bin/perl -w"
/nix/store/8w5hqbhxag9wh6il27mcw2ipm31s049b-parallel-20180422
```
