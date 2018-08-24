From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180722 -> 20180822
Date: Fri, 24 Aug 2018 06:41:58 +0000
Message-ID: <45548.c415666907@nixpkgs.nixlore.dev>
In-Reply-To: <45548@nixpkgs.nixlore.dev>
References: <45548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45548#issuecomment-415666907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45548&attempt_id=fdf3757a-9afb-46c1-bbcb-b7e7c9f61280)

Attempted: parallel

Partial log (click to expand)
```
/nix/store/3g5x0akrw1mp1mlni5zxc3ay17vjyzk2-parallel-20180822/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/vnzim0vq77xybp501l6mf6idlnqcs07z-perl-5.28.0/bin/perl"
/nix/store/3g5x0akrw1mp1mlni5zxc3ay17vjyzk2-parallel-20180822/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/3g5x0akrw1mp1mlni5zxc3ay17vjyzk2-parallel-20180822/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/bash"
/nix/store/3g5x0akrw1mp1mlni5zxc3ay17vjyzk2-parallel-20180822/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/bash"
/nix/store/3g5x0akrw1mp1mlni5zxc3ay17vjyzk2-parallel-20180822/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/bash"
/nix/store/3g5x0akrw1mp1mlni5zxc3ay17vjyzk2-parallel-20180822/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/vnzim0vq77xybp501l6mf6idlnqcs07z-perl-5.28.0/bin/perl"
/nix/store/3g5x0akrw1mp1mlni5zxc3ay17vjyzk2-parallel-20180822/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/vnzim0vq77xybp501l6mf6idlnqcs07z-perl-5.28.0/bin/perl -w"
/nix/store/3g5x0akrw1mp1mlni5zxc3ay17vjyzk2-parallel-20180822/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/vnzim0vq77xybp501l6mf6idlnqcs07z-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/3g5x0akrw1mp1mlni5zxc3ay17vjyzk2-parallel-20180822...
/nix/store/3g5x0akrw1mp1mlni5zxc3ay17vjyzk2-parallel-20180822
```
