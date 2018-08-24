From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180722 -> 20180822
Date: Fri, 24 Aug 2018 06:40:24 +0000
Message-ID: <45548.c415666617@nixpkgs.nixlore.dev>
In-Reply-To: <45548@nixpkgs.nixlore.dev>
References: <45548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45548#issuecomment-415666617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45548&attempt_id=f3d96e57-2617-417f-962e-a92075b6540d)

Attempted: parallel

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/4lgq2gcrvib2pxyixc4irrr4665blydm-parallel-20180822
/nix/store/4lgq2gcrvib2pxyixc4irrr4665blydm-parallel-20180822/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/d6j9c4rdadg3v3iifrpld7c7w7r7p2qi-perl-5.28.0/bin/perl -w"
/nix/store/4lgq2gcrvib2pxyixc4irrr4665blydm-parallel-20180822/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash"
/nix/store/4lgq2gcrvib2pxyixc4irrr4665blydm-parallel-20180822/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/d6j9c4rdadg3v3iifrpld7c7w7r7p2qi-perl-5.28.0/bin/perl"
/nix/store/4lgq2gcrvib2pxyixc4irrr4665blydm-parallel-20180822/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/4lgq2gcrvib2pxyixc4irrr4665blydm-parallel-20180822/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash"
/nix/store/4lgq2gcrvib2pxyixc4irrr4665blydm-parallel-20180822/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/d6j9c4rdadg3v3iifrpld7c7w7r7p2qi-perl-5.28.0/bin/perl"
/nix/store/4lgq2gcrvib2pxyixc4irrr4665blydm-parallel-20180822/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash"
/nix/store/4lgq2gcrvib2pxyixc4irrr4665blydm-parallel-20180822/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/d6j9c4rdadg3v3iifrpld7c7w7r7p2qi-perl-5.28.0/bin/perl -w"
/nix/store/4lgq2gcrvib2pxyixc4irrr4665blydm-parallel-20180822
```
