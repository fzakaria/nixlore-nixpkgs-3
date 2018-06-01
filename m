From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {g,w}llvm: 1.2.1 -> 1.2.2
Date: Fri, 01 Jun 2018 20:06:28 +0000
Message-ID: <41372.c393994939@nixpkgs.nixlore.dev>
In-Reply-To: <41372@nixpkgs.nixlore.dev>
References: <41372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41372#issuecomment-393994939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41372&attempt_id=fb79cc8a-9c89-42b6-a020-745955de4060)

Attempted: gllvm

Partial log (click to expand)
```
/nix/store/q0mahfcwr4w67crs4avxbklral7xnnwx-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_gllvm.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/q0mahfcwr4w67crs4avxbklral7xnnwx-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_gllvm_git.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/q0mahfcwr4w67crs4avxbklral7xnnwx-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/handle-bi.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/q0mahfcwr4w67crs4avxbklral7xnnwx-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_gllvm_tarball.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/q0mahfcwr4w67crs4avxbklral7xnnwx-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_wllvm_git.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/q0mahfcwr4w67crs4avxbklral7xnnwx-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_wllvm_tarball.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/q0mahfcwr4w67crs4avxbklral7xnnwx-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/copy-native-bi.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/q0mahfcwr4w67crs4avxbklral7xnnwx-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/.travis/test.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash -x"
checking for references to /build in /nix/store/q0mahfcwr4w67crs4avxbklral7xnnwx-gllvm-1.2.2...
/nix/store/gfagmny2sq60jvwayf0f66xiq5jb83dg-gllvm-1.2.2-bin
```
