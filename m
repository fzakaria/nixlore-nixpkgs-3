From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.3.2 -> 3.3.3
Date: Thu, 01 Nov 2018 14:21:55 +0000
Message-ID: <49583.c435055673@nixpkgs.nixlore.dev>
In-Reply-To: <49583@nixpkgs.nixlore.dev>
References: <49583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49583#issuecomment-435055673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49583&attempt_id=b55d2851-f82a-4abd-bc2b-4bbfdd58e2b9)

Attempted: libarchive, ostree, fwup

Partial log (click to expand)
```
/nix/store/5zff22y4nr21cqxf3rn52rl302la0643-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-archivez.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/5zff22y4nr21cqxf3rn52rl302la0643-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-pull-subpath.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/5zff22y4nr21cqxf3rn52rl302la0643-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-basic-root.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/5zff22y4nr21cqxf3rn52rl302la0643-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-basic-user-only.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/5zff22y4nr21cqxf3rn52rl302la0643-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-basic-user.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/5zff22y4nr21cqxf3rn52rl302la0643-ostree-2018.8-installedTests/libexec/installed-tests/libostree/test-basic.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5zff22y4nr21cqxf3rn52rl302la0643-ostree-2018.8-installedTests...
/nix/store/5nv4mv5c53nf3gvbkg6ah62l4y01kjwv-libarchive-3.3.3
/nix/store/67p5wp97p3iqyiwv4mw7wzzlbj0x6d5p-ostree-2018.8
/nix/store/ypi2f3sq0lvx6d8pj9blhpxg667ib8cl-fwup-1.2.5
```
