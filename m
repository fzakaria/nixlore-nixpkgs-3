From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss: 2018-01-05 -> 2018-04-05
Date: Wed, 11 Apr 2018 05:06:00 +0000
Message-ID: <38474.c380328462@nixpkgs.nixlore.dev>
In-Reply-To: <38474@nixpkgs.nixlore.dev>
References: <38474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38474#issuecomment-380328462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38474&attempt_id=111ceb36-0a61-44d1-a053-511c0e6d6518)

Attempted: tt-rss

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/naj9z0rrqmzv4nv4im1j2xkmv2dhixah-tt-rss-2018-04-05/lib
patching script interpreter paths in /nix/store/naj9z0rrqmzv4nv4im1j2xkmv2dhixah-tt-rss-2018-04-05
/nix/store/naj9z0rrqmzv4nv4im1j2xkmv2dhixah-tt-rss-2018-04-05/lib/dojo-src/rebuild-dojo.sh: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/naj9z0rrqmzv4nv4im1j2xkmv2dhixah-tt-rss-2018-04-05/utils/regen_config_checks.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/naj9z0rrqmzv4nv4im1j2xkmv2dhixah-tt-rss-2018-04-05/utils/update-translations.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/naj9z0rrqmzv4nv4im1j2xkmv2dhixah-tt-rss-2018-04-05
```
