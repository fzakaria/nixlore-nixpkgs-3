From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.8.7 -> 0.8.9
Date: Tue, 27 Feb 2018 05:05:38 +0000
Message-ID: <35741.c368748773@nixpkgs.nixlore.dev>
In-Reply-To: <35741@nixpkgs.nixlore.dev>
References: <35741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35741#issuecomment-368748773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35741&attempt_id=c7898910-6cdb-4cc0-8557-aceaee95174b)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/c32l6k00aj0k3h6csmc9glg7xk8jq6v8-joker-0.8.9
/nix/store/c32l6k00aj0k3h6csmc9glg7xk8jq6v8-joker-0.8.9/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/c32l6k00aj0k3h6csmc9glg7xk8jq6v8-joker-0.8.9/share/go/src/github.com/candid82/joker/std/generate-std.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/c32l6k00aj0k3h6csmc9glg7xk8jq6v8-joker-0.8.9/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/c32l6k00aj0k3h6csmc9glg7xk8jq6v8-joker-0.8.9/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/c32l6k00aj0k3h6csmc9glg7xk8jq6v8-joker-0.8.9/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/c32l6k00aj0k3h6csmc9glg7xk8jq6v8-joker-0.8.9/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-joker-0.8.9.drv-0 in /nix/store/c32l6k00aj0k3h6csmc9glg7xk8jq6v8-joker-0.8.9...
/nix/store/16sl6aacbf5yg39jy7k5851ixs26hsnh-joker-0.8.9-bin
```
