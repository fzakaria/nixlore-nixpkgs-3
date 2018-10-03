From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180822 -> 20180922
Date: Wed, 03 Oct 2018 12:08:22 +0000
Message-ID: <47741.c426612964@nixpkgs.nixlore.dev>
In-Reply-To: <47741@nixpkgs.nixlore.dev>
References: <47741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47741#issuecomment-426612964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47741&attempt_id=10905e3c-9c8f-4ba3-90b1-625ea2c43233)

Attempted: parallel

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/sriljkz9s0q0x38lf47zramxm8mzb0df-parallel-20180922
/nix/store/sriljkz9s0q0x38lf47zramxm8mzb0df-parallel-20180922/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/bin/perl -w"
/nix/store/sriljkz9s0q0x38lf47zramxm8mzb0df-parallel-20180922/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/sriljkz9s0q0x38lf47zramxm8mzb0df-parallel-20180922/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/bin/perl"
/nix/store/sriljkz9s0q0x38lf47zramxm8mzb0df-parallel-20180922/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/sriljkz9s0q0x38lf47zramxm8mzb0df-parallel-20180922/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/sriljkz9s0q0x38lf47zramxm8mzb0df-parallel-20180922/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/bin/perl"
/nix/store/sriljkz9s0q0x38lf47zramxm8mzb0df-parallel-20180922/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/sriljkz9s0q0x38lf47zramxm8mzb0df-parallel-20180922/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/bin/perl -w"
/nix/store/sriljkz9s0q0x38lf47zramxm8mzb0df-parallel-20180922
```
