From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180122 -> 20180222
Date: Fri, 09 Mar 2018 15:52:11 +0000
Message-ID: <36660.c371852143@nixpkgs.nixlore.dev>
In-Reply-To: <36660@nixpkgs.nixlore.dev>
References: <36660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36660#issuecomment-371852143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36660&attempt_id=6b080fd1-0b23-4da6-8052-5f6346f0612f)

Partial log (click to expand)
```
/nix/store/zcsi03yddfmpyfs5zzfx65rg7fj5sjgj-parallel-20180222/bin/.parallel-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl"
/nix/store/zcsi03yddfmpyfs5zzfx65rg7fj5sjgj-parallel-20180222/bin/env_parallel.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/zcsi03yddfmpyfs5zzfx65rg7fj5sjgj-parallel-20180222/bin/env_parallel.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/zcsi03yddfmpyfs5zzfx65rg7fj5sjgj-parallel-20180222/bin/env_parallel: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/zcsi03yddfmpyfs5zzfx65rg7fj5sjgj-parallel-20180222/bin/parset: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/zcsi03yddfmpyfs5zzfx65rg7fj5sjgj-parallel-20180222/bin/parcat: interpreter directive changed from "/usr/bin/perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl"
/nix/store/zcsi03yddfmpyfs5zzfx65rg7fj5sjgj-parallel-20180222/bin/niceload: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl -w"
/nix/store/zcsi03yddfmpyfs5zzfx65rg7fj5sjgj-parallel-20180222/bin/sql: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/zcsi03yddfmpyfs5zzfx65rg7fj5sjgj-parallel-20180222...
/nix/store/zcsi03yddfmpyfs5zzfx65rg7fj5sjgj-parallel-20180222
```
