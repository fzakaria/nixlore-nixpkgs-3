From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss: 2018-01-05 -> 2018-04-05
Date: Wed, 11 Apr 2018 05:06:14 +0000
Message-ID: <38474.c380328488@nixpkgs.nixlore.dev>
In-Reply-To: <38474@nixpkgs.nixlore.dev>
References: <38474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38474#issuecomment-380328488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38474&attempt_id=d2e9fed8-1768-4191-880d-dec5f1c72a00)

Attempted: tt-rss

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2lsxbyjlcz02l3fc7gycsxc5qiv0jdw5-tt-rss-2018-04-05
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2lsxbyjlcz02l3fc7gycsxc5qiv0jdw5-tt-rss-2018-04-05/lib
patching script interpreter paths in /nix/store/2lsxbyjlcz02l3fc7gycsxc5qiv0jdw5-tt-rss-2018-04-05
/nix/store/2lsxbyjlcz02l3fc7gycsxc5qiv0jdw5-tt-rss-2018-04-05/lib/dojo-src/rebuild-dojo.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/2lsxbyjlcz02l3fc7gycsxc5qiv0jdw5-tt-rss-2018-04-05/utils/regen_config_checks.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/2lsxbyjlcz02l3fc7gycsxc5qiv0jdw5-tt-rss-2018-04-05/utils/update-translations.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-tt-rss-2018-04-05.drv-0 in /nix/store/2lsxbyjlcz02l3fc7gycsxc5qiv0jdw5-tt-rss-2018-04-05...
/nix/store/2lsxbyjlcz02l3fc7gycsxc5qiv0jdw5-tt-rss-2018-04-05
```
