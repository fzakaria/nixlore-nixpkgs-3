From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20171022 -> 20180122
Date: Wed, 24 Jan 2018 20:48:29 +0000
Message-ID: <34121.r91325072@nixpkgs.nixlore.dev>
In-Reply-To: <34121@nixpkgs.nixlore.dev>
References: <34121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34121#pullrequestreview-91325072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
stripping (with command strip and flags -S) in /nix/store/yiiz651nmqmc44fqqa80nxir800djzxc-parallel-20180122/bin
patching script interpreter paths in /nix/store/yiiz651nmqmc44fqqa80nxir800djzxc-parallel-20180122
/nix/store/yiiz651nmqmc44fqqa80nxir800djzxc-parallel-20180122/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/sfjqpwfh96bwckzzlrfq0hxv99xrxp9a-perl-5.24.3/bin/perl -w"
/nix/store/yiiz651nmqmc44fqqa80nxir800djzxc-parallel-20180122/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/sfjqpwfh96bwckzzlrfq0hxv99xrxp9a-perl-5.24.3/bin/perl"
/nix/store/yiiz651nmqmc44fqqa80nxir800djzxc-parallel-20180122/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/sh"
/nix/store/yiiz651nmqmc44fqqa80nxir800djzxc-parallel-20180122/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash"
/nix/store/yiiz651nmqmc44fqqa80nxir800djzxc-parallel-20180122/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/sfjqpwfh96bwckzzlrfq0hxv99xrxp9a-perl-5.24.3/bin/perl"
/nix/store/yiiz651nmqmc44fqqa80nxir800djzxc-parallel-20180122/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash"
/nix/store/yiiz651nmqmc44fqqa80nxir800djzxc-parallel-20180122/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/sfjqpwfh96bwckzzlrfq0hxv99xrxp9a-perl-5.24.3/bin/perl -w"
/nix/store/yiiz651nmqmc44fqqa80nxir800djzxc-parallel-20180122
```
