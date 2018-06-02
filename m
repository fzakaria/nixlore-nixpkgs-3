From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.14 -> 0.4.15
Date: Sat, 02 Jun 2018 08:51:52 +0000
Message-ID: <41376.c394071110@nixpkgs.nixlore.dev>
In-Reply-To: <41376@nixpkgs.nixlore.dev>
References: <41376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41376#issuecomment-394071110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41376&attempt_id=ef4966ab-e5a3-4618-b3de-dc41578ed60b)

Attempted: ipfs

Partial log (click to expand)
```
/nix/store/a0zhxs5m7v84fwa6aadb4xnig7h8cg60-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0300-docker-image.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/a0zhxs5m7v84fwa6aadb4xnig7h8cg60-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0301-docker-migrate.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/a0zhxs5m7v84fwa6aadb4xnig7h8cg60-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0400-api-security.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/a0zhxs5m7v84fwa6aadb4xnig7h8cg60-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0410-api-add.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/a0zhxs5m7v84fwa6aadb4xnig7h8cg60-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0500-issues-and-regressions-offline.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/a0zhxs5m7v84fwa6aadb4xnig7h8cg60-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0600-issues-and-regressions-online.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/a0zhxs5m7v84fwa6aadb4xnig7h8cg60-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/x0601-pin-fail-test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/a0zhxs5m7v84fwa6aadb4xnig7h8cg60-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness_test_coverage_helper.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/a0zhxs5m7v84fwa6aadb4xnig7h8cg60-ipfs-0.4.15...
/nix/store/f9y20ygw790rn6bzi364dgmgczfzqlm6-ipfs-0.4.15-bin
```
