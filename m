From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180322 -> 20180422
Date: Mon, 23 Apr 2018 19:57:44 +0000
Message-ID: <39378.c383702715@nixpkgs.nixlore.dev>
In-Reply-To: <39378@nixpkgs.nixlore.dev>
References: <39378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39378#issuecomment-383702715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39378&attempt_id=d27053bc-d5b2-4d76-ba9e-3952b7920087)

Attempted: parallel

Partial log (click to expand)
```
/nix/store/r94s4fnp20c8pkj441b1y4q5sa1pws7k-parallel-20180422/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/420jklpy57nw3nwmi48lxvgj4bfymi3d-perl-5.24.3/bin/perl"
/nix/store/r94s4fnp20c8pkj441b1y4q5sa1pws7k-parallel-20180422/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/njrnxg4wvqkfz2qfrxqyrac5lsq5q1jr-bash-4.4-p19/bin/sh"
/nix/store/r94s4fnp20c8pkj441b1y4q5sa1pws7k-parallel-20180422/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/njrnxg4wvqkfz2qfrxqyrac5lsq5q1jr-bash-4.4-p19/bin/bash"
/nix/store/r94s4fnp20c8pkj441b1y4q5sa1pws7k-parallel-20180422/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/njrnxg4wvqkfz2qfrxqyrac5lsq5q1jr-bash-4.4-p19/bin/bash"
/nix/store/r94s4fnp20c8pkj441b1y4q5sa1pws7k-parallel-20180422/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/njrnxg4wvqkfz2qfrxqyrac5lsq5q1jr-bash-4.4-p19/bin/bash"
/nix/store/r94s4fnp20c8pkj441b1y4q5sa1pws7k-parallel-20180422/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/420jklpy57nw3nwmi48lxvgj4bfymi3d-perl-5.24.3/bin/perl"
/nix/store/r94s4fnp20c8pkj441b1y4q5sa1pws7k-parallel-20180422/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/420jklpy57nw3nwmi48lxvgj4bfymi3d-perl-5.24.3/bin/perl -w"
/nix/store/r94s4fnp20c8pkj441b1y4q5sa1pws7k-parallel-20180422/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/420jklpy57nw3nwmi48lxvgj4bfymi3d-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/r94s4fnp20c8pkj441b1y4q5sa1pws7k-parallel-20180422...
/nix/store/r94s4fnp20c8pkj441b1y4q5sa1pws7k-parallel-20180422
```
