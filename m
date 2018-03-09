From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180122 -> 20180222
Date: Fri, 09 Mar 2018 15:48:46 +0000
Message-ID: <36660.c371851033@nixpkgs.nixlore.dev>
In-Reply-To: <36660@nixpkgs.nixlore.dev>
References: <36660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36660#issuecomment-371851033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36660&attempt_id=c013e7ec-673e-489d-9d18-3f7d36fbbfbf)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/4gyghwlaz2hk7qv9vnb0b9r1vd2i04k1-parallel-20180222
/nix/store/4gyghwlaz2hk7qv9vnb0b9r1vd2i04k1-parallel-20180222/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl -w"
/nix/store/4gyghwlaz2hk7qv9vnb0b9r1vd2i04k1-parallel-20180222/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/4gyghwlaz2hk7qv9vnb0b9r1vd2i04k1-parallel-20180222/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl"
/nix/store/4gyghwlaz2hk7qv9vnb0b9r1vd2i04k1-parallel-20180222/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/4gyghwlaz2hk7qv9vnb0b9r1vd2i04k1-parallel-20180222/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/4gyghwlaz2hk7qv9vnb0b9r1vd2i04k1-parallel-20180222/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl"
/nix/store/4gyghwlaz2hk7qv9vnb0b9r1vd2i04k1-parallel-20180222/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/4gyghwlaz2hk7qv9vnb0b9r1vd2i04k1-parallel-20180222/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl -w"
/nix/store/4gyghwlaz2hk7qv9vnb0b9r1vd2i04k1-parallel-20180222
```
