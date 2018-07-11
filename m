From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.9.3 -> 0.9.4
Date: Wed, 11 Jul 2018 09:46:21 +0000
Message-ID: <43334.c404110646@nixpkgs.nixlore.dev>
In-Reply-To: <43334@nixpkgs.nixlore.dev>
References: <43334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43334#issuecomment-404110646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43334&attempt_id=71e1b009-cec7-4ce8-8d93-6a9d85a657df)

Attempted: joker

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0ssq79c4p6frl9mg12i1kj32kvw15x4s-joker-0.9.4
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0ssq79c4p6frl9mg12i1kj32kvw15x4s-joker-0.9.4
/nix/store/0ssq79c4p6frl9mg12i1kj32kvw15x4s-joker-0.9.4/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/0ssq79c4p6frl9mg12i1kj32kvw15x4s-joker-0.9.4/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/0ssq79c4p6frl9mg12i1kj32kvw15x4s-joker-0.9.4/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/0ssq79c4p6frl9mg12i1kj32kvw15x4s-joker-0.9.4/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/0ssq79c4p6frl9mg12i1kj32kvw15x4s-joker-0.9.4/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /tmp/nix-build-joker-0.9.4.drv-0 in /nix/store/0ssq79c4p6frl9mg12i1kj32kvw15x4s-joker-0.9.4...
/nix/store/lk5dhdynml5z47nhlq921yrcpwg9fq3b-joker-0.9.4-bin
```
