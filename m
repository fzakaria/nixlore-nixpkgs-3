From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.30 -> 1.2.31
Date: Sun, 25 Mar 2018 23:40:16 +0000
Message-ID: <37812.c376013192@nixpkgs.nixlore.dev>
In-Reply-To: <37812@nixpkgs.nixlore.dev>
References: <37812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37812#issuecomment-376013192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37812&attempt_id=928bed17-4368-471a-bec4-69cdfc80a063)

Attempted: kotlin

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ip6yzscp9mi4m55i3if6g892qhb51dz6-kotlin-1.2.31/lib  /nix/store/ip6yzscp9mi4m55i3if6g892qhb51dz6-kotlin-1.2.31/bin
patching script interpreter paths in /nix/store/ip6yzscp9mi4m55i3if6g892qhb51dz6-kotlin-1.2.31
/nix/store/ip6yzscp9mi4m55i3if6g892qhb51dz6-kotlin-1.2.31/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/ip6yzscp9mi4m55i3if6g892qhb51dz6-kotlin-1.2.31/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/ip6yzscp9mi4m55i3if6g892qhb51dz6-kotlin-1.2.31/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/ip6yzscp9mi4m55i3if6g892qhb51dz6-kotlin-1.2.31/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/ip6yzscp9mi4m55i3if6g892qhb51dz6-kotlin-1.2.31/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/ip6yzscp9mi4m55i3if6g892qhb51dz6-kotlin-1.2.31
```
