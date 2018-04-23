From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180322 -> 20180422
Date: Mon, 23 Apr 2018 19:57:24 +0000
Message-ID: <39378.c383702630@nixpkgs.nixlore.dev>
In-Reply-To: <39378@nixpkgs.nixlore.dev>
References: <39378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39378#issuecomment-383702630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39378&attempt_id=ab6b4442-e165-44c3-adf5-4e4f9f2b17fd)

Attempted: parallel

Partial log (click to expand)
```
/nix/store/wdl8v8qsk5vsq82if2caxscdbsaml6cb-parallel-20180422/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/x2dhgf66sqhgzgi1cpbiws21hfk614d1-perl-5.24.3/bin/perl -w"
/nix/store/wdl8v8qsk5vsq82if2caxscdbsaml6cb-parallel-20180422/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/x2dhgf66sqhgzgi1cpbiws21hfk614d1-perl-5.24.3/bin/perl -w"
/nix/store/wdl8v8qsk5vsq82if2caxscdbsaml6cb-parallel-20180422/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/x2dhgf66sqhgzgi1cpbiws21hfk614d1-perl-5.24.3/bin/perl"
/nix/store/wdl8v8qsk5vsq82if2caxscdbsaml6cb-parallel-20180422/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/67jl332fgxr2yi7cw1hjxjsvi9znsl53-bash-4.4-p19/bin/bash"
/nix/store/wdl8v8qsk5vsq82if2caxscdbsaml6cb-parallel-20180422/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/67jl332fgxr2yi7cw1hjxjsvi9znsl53-bash-4.4-p19/bin/bash"
/nix/store/wdl8v8qsk5vsq82if2caxscdbsaml6cb-parallel-20180422/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/67jl332fgxr2yi7cw1hjxjsvi9znsl53-bash-4.4-p19/bin/bash"
/nix/store/wdl8v8qsk5vsq82if2caxscdbsaml6cb-parallel-20180422/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/67jl332fgxr2yi7cw1hjxjsvi9znsl53-bash-4.4-p19/bin/sh"
/nix/store/wdl8v8qsk5vsq82if2caxscdbsaml6cb-parallel-20180422/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/x2dhgf66sqhgzgi1cpbiws21hfk614d1-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/wdl8v8qsk5vsq82if2caxscdbsaml6cb-parallel-20180422...
/nix/store/wdl8v8qsk5vsq82if2caxscdbsaml6cb-parallel-20180422
```
