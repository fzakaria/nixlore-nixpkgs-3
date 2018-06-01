From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {g,w}llvm: 1.2.1 -> 1.2.2
Date: Fri, 01 Jun 2018 20:08:48 +0000
Message-ID: <41372.c393995498@nixpkgs.nixlore.dev>
In-Reply-To: <41372@nixpkgs.nixlore.dev>
References: <41372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41372#issuecomment-393995498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41372&attempt_id=67349cb2-a0d0-4fce-92e5-dbebd96cc5f7)

Attempted: gllvm

Partial log (click to expand)
```
/nix/store/r59m77rhljdcz3iyh12y4qb9zys38pws-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/build_linux_wllvm_tarball.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/r59m77rhljdcz3iyh12y4qb9zys38pws-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/convert-thin-archive.sh: interpreter directive changed from "/bin/bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/r59m77rhljdcz3iyh12y4qb9zys38pws-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/copy-missing-o.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/r59m77rhljdcz3iyh12y4qb9zys38pws-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/copy-native-bi.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/r59m77rhljdcz3iyh12y4qb9zys38pws-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/copy.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/r59m77rhljdcz3iyh12y4qb9zys38pws-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/handle-bi.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/r59m77rhljdcz3iyh12y4qb9zys38pws-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/init_script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/r59m77rhljdcz3iyh12y4qb9zys38pws-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/install-kernel.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/r59m77rhljdcz3iyh12y4qb9zys38pws-gllvm-1.2.2/share/go/src/github.com/SRI-CSL/gllvm/examples/linux-kernel/link-vmlinux.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/vndvm47frfcqzhrl68qp1p2zff6c77bz-gllvm-1.2.2-bin
```
