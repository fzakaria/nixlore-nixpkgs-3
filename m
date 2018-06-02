From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.14 -> 0.4.15
Date: Sat, 02 Jun 2018 08:26:38 +0000
Message-ID: <41376.c394069614@nixpkgs.nixlore.dev>
In-Reply-To: <41376@nixpkgs.nixlore.dev>
References: <41376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41376#issuecomment-394069614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41376&attempt_id=d1a1e161-ddf9-4c2b-bfa8-78b76f1eccbe)

Attempted: ipfs

Partial log (click to expand)
```
/nix/store/vr8m5kwl4zi62d1nxdysrqc08xla286d-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/bin/archive-branches.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/vr8m5kwl4zi62d1nxdysrqc08xla286d-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/bin/dist_get: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/vr8m5kwl4zi62d1nxdysrqc08xla286d-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/bin/check_version: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/vr8m5kwl4zi62d1nxdysrqc08xla286d-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/misc/launchd/install.sh: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/vr8m5kwl4zi62d1nxdysrqc08xla286d-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/cmd/ipfs/dist/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/vr8m5kwl4zi62d1nxdysrqc08xla286d-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/docs/generate-authors.sh: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/vr8m5kwl4zi62d1nxdysrqc08xla286d-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/plugin/plugins/gen_main.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/vr8m5kwl4zi62d1nxdysrqc08xla286d-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/plugin/loader/preload.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/vr8m5kwl4zi62d1nxdysrqc08xla286d-ipfs-0.4.15...
/nix/store/rxrylizmlyiyrzhpisqf7k9yis9z92nn-ipfs-0.4.15-bin
```
