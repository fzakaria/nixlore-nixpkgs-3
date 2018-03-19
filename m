From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hologram: 20170130 -> 20180319
Date: Mon, 19 Mar 2018 22:35:14 +0000
Message-ID: <37393.c374407242@nixpkgs.nixlore.dev>
In-Reply-To: <37393@nixpkgs.nixlore.dev>
References: <37393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37393#issuecomment-374407242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37393&attempt_id=c1e889da-6403-4587-aaa9-99e501ee2a6d)

Attempted: hologram

Partial log (click to expand)
```
/nix/store/0ij3fw1jvfjdnm42s16gv4svv6klayaa-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/agent/support/darwin/postinstall.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/0ij3fw1jvfjdnm42s16gv4svv6klayaa-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/agent/support/darwin/preinstall.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/0ij3fw1jvfjdnm42s16gv4svv6klayaa-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/buildscripts/build_all_pkgs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/0ij3fw1jvfjdnm42s16gv4svv6klayaa-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/buildscripts/generate_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/0ij3fw1jvfjdnm42s16gv4svv6klayaa-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/buildscripts/compile_hologram.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/0ij3fw1jvfjdnm42s16gv4svv6klayaa-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/buildscripts/build_linux_pkgs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/0ij3fw1jvfjdnm42s16gv4svv6klayaa-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/buildscripts/build_osx_pkgs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/0ij3fw1jvfjdnm42s16gv4svv6klayaa-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/buildscripts/start.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/0ij3fw1jvfjdnm42s16gv4svv6klayaa-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/vendor/github.com/peterbourgon/g2s/fix.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/mxhsvjwc6p0ckhyp714dr9kzcdqagmkv-hologram-20180319-a7bab58-bin
```
