From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.8.6 -> 0.8.7
Date: Sun, 17 Dec 2017 04:22:37 +0000
Message-ID: <32748.r83989628@nixpkgs.nixlore.dev>
In-Reply-To: <32748@nixpkgs.nixlore.dev>
References: <32748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32748#pullrequestreview-83989628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
shrinking RPATHs of ELF executables and libraries in /nix/store/jxy7s01x35w72gl6dlcbz76rvnyycy08-joker-0.8.7
patching script interpreter paths in /nix/store/jxy7s01x35w72gl6dlcbz76rvnyycy08-joker-0.8.7
/nix/store/jxy7s01x35w72gl6dlcbz76rvnyycy08-joker-0.8.7/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/bash"
/nix/store/jxy7s01x35w72gl6dlcbz76rvnyycy08-joker-0.8.7/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/bash"
/nix/store/jxy7s01x35w72gl6dlcbz76rvnyycy08-joker-0.8.7/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/bash"
/nix/store/jxy7s01x35w72gl6dlcbz76rvnyycy08-joker-0.8.7/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/bash"
/nix/store/jxy7s01x35w72gl6dlcbz76rvnyycy08-joker-0.8.7/share/go/src/github.com/candid82/joker/std/generate-std.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/bash"
/nix/store/jxy7s01x35w72gl6dlcbz76rvnyycy08-joker-0.8.7/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-joker-0.8.7.drv-0 in /nix/store/jxy7s01x35w72gl6dlcbz76rvnyycy08-joker-0.8.7...
/nix/store/0dq7zcggxsh305pc1y10j0g6lq4m0m75-joker-0.8.7-bin
```
