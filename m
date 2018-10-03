From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180822 -> 20180922
Date: Wed, 03 Oct 2018 12:08:23 +0000
Message-ID: <47741.c426612975@nixpkgs.nixlore.dev>
In-Reply-To: <47741@nixpkgs.nixlore.dev>
References: <47741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47741#issuecomment-426612975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47741&attempt_id=54a9396a-a296-46bc-9ead-a8b30f3d3b38)

Attempted: parallel

Partial log (click to expand)
```
/nix/store/l7yhbz7198z0xpx710w5875slc9xbwy0-parallel-20180922/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl"
/nix/store/l7yhbz7198z0xpx710w5875slc9xbwy0-parallel-20180922/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/l7yhbz7198z0xpx710w5875slc9xbwy0-parallel-20180922/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/l7yhbz7198z0xpx710w5875slc9xbwy0-parallel-20180922/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/l7yhbz7198z0xpx710w5875slc9xbwy0-parallel-20180922/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/l7yhbz7198z0xpx710w5875slc9xbwy0-parallel-20180922/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl"
/nix/store/l7yhbz7198z0xpx710w5875slc9xbwy0-parallel-20180922/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl -w"
/nix/store/l7yhbz7198z0xpx710w5875slc9xbwy0-parallel-20180922/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/l7yhbz7198z0xpx710w5875slc9xbwy0-parallel-20180922...
/nix/store/l7yhbz7198z0xpx710w5875slc9xbwy0-parallel-20180922
```
