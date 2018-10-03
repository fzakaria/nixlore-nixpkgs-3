From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180822 -> 20180922
Date: Wed, 03 Oct 2018 12:08:53 +0000
Message-ID: <47741.c426613131@nixpkgs.nixlore.dev>
In-Reply-To: <47741@nixpkgs.nixlore.dev>
References: <47741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47741#issuecomment-426613131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47741&attempt_id=bb8457de-3312-4bef-90cc-b274c4f58dd5)

Attempted: parallel

Partial log (click to expand)
```
/nix/store/z02g68659ajxdjf51lijn2jkg5w2q1fn-parallel-20180922/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/z02g68659ajxdjf51lijn2jkg5w2q1fn-parallel-20180922/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/z02g68659ajxdjf51lijn2jkg5w2q1fn-parallel-20180922/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl"
/nix/store/z02g68659ajxdjf51lijn2jkg5w2q1fn-parallel-20180922/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/z02g68659ajxdjf51lijn2jkg5w2q1fn-parallel-20180922/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/z02g68659ajxdjf51lijn2jkg5w2q1fn-parallel-20180922/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl"
/nix/store/z02g68659ajxdjf51lijn2jkg5w2q1fn-parallel-20180922/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl -w"
/nix/store/z02g68659ajxdjf51lijn2jkg5w2q1fn-parallel-20180922/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/z02g68659ajxdjf51lijn2jkg5w2q1fn-parallel-20180922...
/nix/store/z02g68659ajxdjf51lijn2jkg5w2q1fn-parallel-20180922
```
