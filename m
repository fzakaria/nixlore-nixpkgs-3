From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {g,w}llvm: 1.2.0 -> 1.2.1
Date: Fri, 18 May 2018 17:59:52 +0000
Message-ID: <40733.c390285524@nixpkgs.nixlore.dev>
In-Reply-To: <40733@nixpkgs.nixlore.dev>
References: <40733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40733#issuecomment-390285524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40733&attempt_id=d30bc4de-7f86-4f37-973e-3c789ccf1a66)

Attempted: gllvm, wllvm

Partial log (click to expand)
```
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/h30x9ifll4js3n7l6a1kflri7ad0hn0h-gllvm-1.2.1
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/h30x9ifll4js3n7l6a1kflri7ad0hn0h-gllvm-1.2.1
/nix/store/h30x9ifll4js3n7l6a1kflri7ad0hn0h-gllvm-1.2.1/share/go/src/github.com/SRI-CSL/gllvm/.travis/test.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash -x"
/nix/store/h30x9ifll4js3n7l6a1kflri7ad0hn0h-gllvm-1.2.1/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_gllvm_git.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/h30x9ifll4js3n7l6a1kflri7ad0hn0h-gllvm-1.2.1/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_wllvm_git.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/h30x9ifll4js3n7l6a1kflri7ad0hn0h-gllvm-1.2.1...
/nix/store/7xq3adnnczqfs91qikgjz7vzc5r1q28w-gllvm-1.2.1-bin
/nix/store/70whkvnd1nj5b3gbl47v68zzdiy8nx97-wllvm-1.2.1
```
