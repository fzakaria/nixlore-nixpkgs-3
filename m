From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.9.1 -> 0.9.2
Date: Thu, 10 May 2018 10:09:50 +0000
Message-ID: <40281.c388012195@nixpkgs.nixlore.dev>
In-Reply-To: <40281@nixpkgs.nixlore.dev>
References: <40281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40281#issuecomment-388012195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40281&attempt_id=393416e0-fdcc-4a28-94c4-a336821e04f6)

Attempted: joker

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cjclr7xj5hq3ni09yw8gp9vcfdxsz7s8-joker-0.9.2
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cjclr7xj5hq3ni09yw8gp9vcfdxsz7s8-joker-0.9.2
/nix/store/cjclr7xj5hq3ni09yw8gp9vcfdxsz7s8-joker-0.9.2/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/cjclr7xj5hq3ni09yw8gp9vcfdxsz7s8-joker-0.9.2/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/cjclr7xj5hq3ni09yw8gp9vcfdxsz7s8-joker-0.9.2/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/cjclr7xj5hq3ni09yw8gp9vcfdxsz7s8-joker-0.9.2/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/cjclr7xj5hq3ni09yw8gp9vcfdxsz7s8-joker-0.9.2/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/cjclr7xj5hq3ni09yw8gp9vcfdxsz7s8-joker-0.9.2...
/nix/store/0wzfa165hds0clqgqs5w66jmdhdzcyar-joker-0.9.2-bin
```
