From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {g,w}llvm: 1.2.1 -> 1.2.2
Date: Fri, 01 Jun 2018 20:06:26 +0000
Message-ID: <41372.c393994931@nixpkgs.nixlore.dev>
In-Reply-To: <41372@nixpkgs.nixlore.dev>
References: <41372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41372#issuecomment-393994931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41372&attempt_id=4ef9c196-97b0-4ece-93fb-396c48919b7b)

Attempted: gllvm

Partial log (click to expand)
```
/nix/store/9vwb690mwvd2hbqanrbla06civxnp32f-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/convert-thin-archive.sh: interpreter directive changed from "/bin/bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/9vwb690mwvd2hbqanrbla06civxnp32f-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/copy-missing-o.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/9vwb690mwvd2hbqanrbla06civxnp32f-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/copy-native-bi.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/9vwb690mwvd2hbqanrbla06civxnp32f-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/copy.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/9vwb690mwvd2hbqanrbla06civxnp32f-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/handle-bi.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/9vwb690mwvd2hbqanrbla06civxnp32f-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/init_script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/9vwb690mwvd2hbqanrbla06civxnp32f-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/install-kernel.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/9vwb690mwvd2hbqanrbla06civxnp32f-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/link-vmlinux.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/9vwb690mwvd2hbqanrbla06civxnp32f-gllvm-1.2.2...
/nix/store/s2xzvxa0i1d994pmnb9if8a6wv6lw2fp-gllvm-1.2.2-bin
```
