From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.30 -> 1.2.31
Date: Sun, 25 Mar 2018 23:39:56 +0000
Message-ID: <37812.c376013175@nixpkgs.nixlore.dev>
In-Reply-To: <37812@nixpkgs.nixlore.dev>
References: <37812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37812#issuecomment-376013175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37812&attempt_id=c4e995d6-7a30-4c9f-8f37-97d0af0f02fe)

Attempted: kotlin

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qqqcgcjlwbn7sp8i1k9z8wskcff6q9jj-kotlin-1.2.31/lib  /nix/store/qqqcgcjlwbn7sp8i1k9z8wskcff6q9jj-kotlin-1.2.31/bin
patching script interpreter paths in /nix/store/qqqcgcjlwbn7sp8i1k9z8wskcff6q9jj-kotlin-1.2.31
/nix/store/qqqcgcjlwbn7sp8i1k9z8wskcff6q9jj-kotlin-1.2.31/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/qqqcgcjlwbn7sp8i1k9z8wskcff6q9jj-kotlin-1.2.31/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/qqqcgcjlwbn7sp8i1k9z8wskcff6q9jj-kotlin-1.2.31/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/qqqcgcjlwbn7sp8i1k9z8wskcff6q9jj-kotlin-1.2.31/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/qqqcgcjlwbn7sp8i1k9z8wskcff6q9jj-kotlin-1.2.31/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-kotlin-1.2.31.drv-0 in /nix/store/qqqcgcjlwbn7sp8i1k9z8wskcff6q9jj-kotlin-1.2.31...
/nix/store/qqqcgcjlwbn7sp8i1k9z8wskcff6q9jj-kotlin-1.2.31
```
