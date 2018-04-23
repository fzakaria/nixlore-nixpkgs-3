From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180322 -> 20180422
Date: Mon, 23 Apr 2018 18:16:34 +0000
Message-ID: <39378.c383672341@nixpkgs.nixlore.dev>
In-Reply-To: <39378@nixpkgs.nixlore.dev>
References: <39378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39378#issuecomment-383672341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39378&attempt_id=37f39ce5-0c02-4bcd-8186-9bc96b34efe7)

Attempted: parallel

Partial log (click to expand)
```
/nix/store/hfnfq3ial6gwdvlmqgxwcr8cqqbc8fxp-parallel-20180422/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/3qhzffjvl8gbiabikiqdnz4jhh9v84nz-perl-5.24.3/bin/perl"
/nix/store/hfnfq3ial6gwdvlmqgxwcr8cqqbc8fxp-parallel-20180422/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/hfnfq3ial6gwdvlmqgxwcr8cqqbc8fxp-parallel-20180422/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/hfnfq3ial6gwdvlmqgxwcr8cqqbc8fxp-parallel-20180422/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/hfnfq3ial6gwdvlmqgxwcr8cqqbc8fxp-parallel-20180422/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/hfnfq3ial6gwdvlmqgxwcr8cqqbc8fxp-parallel-20180422/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/3qhzffjvl8gbiabikiqdnz4jhh9v84nz-perl-5.24.3/bin/perl"
/nix/store/hfnfq3ial6gwdvlmqgxwcr8cqqbc8fxp-parallel-20180422/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/3qhzffjvl8gbiabikiqdnz4jhh9v84nz-perl-5.24.3/bin/perl -w"
/nix/store/hfnfq3ial6gwdvlmqgxwcr8cqqbc8fxp-parallel-20180422/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/3qhzffjvl8gbiabikiqdnz4jhh9v84nz-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/hfnfq3ial6gwdvlmqgxwcr8cqqbc8fxp-parallel-20180422...
/nix/store/hfnfq3ial6gwdvlmqgxwcr8cqqbc8fxp-parallel-20180422
```
