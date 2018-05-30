From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: 2.3.4 -> 2.4.2
Date: Wed, 30 May 2018 09:47:29 +0000
Message-ID: <41249.c393100133@nixpkgs.nixlore.dev>
In-Reply-To: <41249@nixpkgs.nixlore.dev>
References: <41249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41249#issuecomment-393100133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41249&attempt_id=3fa1fe6d-8bbf-4242-8046-dc3656f4df72)

Attempted: git-lfs

Partial log (click to expand)
```
/nix/store/2i08nr7hdx3dfwd52jg4azv8frr9j7ag-git-lfs-2.4.2/share/go/src/github.com/git-lfs/git-lfs/rpm/golang_patch.bsh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/2i08nr7hdx3dfwd52jg4azv8frr9j7ag-git-lfs-2.4.2/share/go/src/github.com/git-lfs/git-lfs/rpm/clean.bsh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/2i08nr7hdx3dfwd52jg4azv8frr9j7ag-git-lfs-2.4.2/share/go/src/github.com/git-lfs/git-lfs/rpm/build_rpms.bsh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/2i08nr7hdx3dfwd52jg4azv8frr9j7ag-git-lfs-2.4.2/share/go/src/github.com/git-lfs/git-lfs/docker/run_dockers.bsh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/2i08nr7hdx3dfwd52jg4azv8frr9j7ag-git-lfs-2.4.2/share/go/src/github.com/git-lfs/git-lfs/docker/test_dockers.bsh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/2i08nr7hdx3dfwd52jg4azv8frr9j7ag-git-lfs-2.4.2/share/go/src/github.com/git-lfs/git-lfs/docker/gpg-agent_preload.bsh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/2i08nr7hdx3dfwd52jg4azv8frr9j7ag-git-lfs-2.4.2/share/go/src/github.com/git-lfs/git-lfs/docker/gpg-agent_stop.bsh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/2i08nr7hdx3dfwd52jg4azv8frr9j7ag-git-lfs-2.4.2/share/go/src/github.com/git-lfs/git-lfs/docker/gpg-agent_start.bsh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/2i08nr7hdx3dfwd52jg4azv8frr9j7ag-git-lfs-2.4.2...
/nix/store/pj5lbbn6va7bkhw7sw7rkbh9rmwfyd0f-git-lfs-2.4.2-bin
```
