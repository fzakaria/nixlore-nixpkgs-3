From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180722 -> 20180822
Date: Fri, 24 Aug 2018 06:40:15 +0000
Message-ID: <45548.c415666588@nixpkgs.nixlore.dev>
In-Reply-To: <45548@nixpkgs.nixlore.dev>
References: <45548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45548#issuecomment-415666588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45548&attempt_id=30d20d14-3406-4184-8c0a-9faa01e9257a)

Attempted: parallel

Partial log (click to expand)
```
/nix/store/5m9zmr0knwsdb90wj0js96bbv0irlqrz-parallel-20180822/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/4z4iw3x8vr8n23hcifnsl0srhrk9p76x-perl-5.28.0/bin/perl -w"
/nix/store/5m9zmr0knwsdb90wj0js96bbv0irlqrz-parallel-20180822/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/5m9zmr0knwsdb90wj0js96bbv0irlqrz-parallel-20180822/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/5m9zmr0knwsdb90wj0js96bbv0irlqrz-parallel-20180822/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/5m9zmr0knwsdb90wj0js96bbv0irlqrz-parallel-20180822/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/4z4iw3x8vr8n23hcifnsl0srhrk9p76x-perl-5.28.0/bin/perl"
/nix/store/5m9zmr0knwsdb90wj0js96bbv0irlqrz-parallel-20180822/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/4z4iw3x8vr8n23hcifnsl0srhrk9p76x-perl-5.28.0/bin/perl"
/nix/store/5m9zmr0knwsdb90wj0js96bbv0irlqrz-parallel-20180822/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/4z4iw3x8vr8n23hcifnsl0srhrk9p76x-perl-5.28.0/bin/perl -w"
/nix/store/5m9zmr0knwsdb90wj0js96bbv0irlqrz-parallel-20180822/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5m9zmr0knwsdb90wj0js96bbv0irlqrz-parallel-20180822...
/nix/store/5m9zmr0knwsdb90wj0js96bbv0irlqrz-parallel-20180822
```
