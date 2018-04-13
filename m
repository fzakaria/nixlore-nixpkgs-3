From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.13 -> 0.4.14
Date: Fri, 13 Apr 2018 04:45:05 +0000
Message-ID: <38828.c381022064@nixpkgs.nixlore.dev>
In-Reply-To: <38828@nixpkgs.nixlore.dev>
References: <38828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38828#issuecomment-381022064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38828&attempt_id=ace086ed-8b0c-41a3-a9ff-b4f9061a9fd4)

Attempted: ipfs

Partial log (click to expand)
```
/nix/store/vxz16s8zzz0f7i4bmf0z4fpk2f9dsr4g-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/bin/test-go-fmt: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/vxz16s8zzz0f7i4bmf0z4fpk2f9dsr4g-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/bin/ipns-republish: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/vxz16s8zzz0f7i4bmf0z4fpk2f9dsr4g-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/bin/check_version: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/vxz16s8zzz0f7i4bmf0z4fpk2f9dsr4g-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/bin/circle.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/vxz16s8zzz0f7i4bmf0z4fpk2f9dsr4g-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/bin/graphmd: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/vxz16s8zzz0f7i4bmf0z4fpk2f9dsr4g-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/bin/dist_get: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/vxz16s8zzz0f7i4bmf0z4fpk2f9dsr4g-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/plugin/plugins/gen_main.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/vxz16s8zzz0f7i4bmf0z4fpk2f9dsr4g-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/plugin/loader/preload.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/vxz16s8zzz0f7i4bmf0z4fpk2f9dsr4g-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/docs/generate-authors.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/ck8gpddznxj6vszkjahr3rdi1if6rvp7-ipfs-0.4.14-bin
```
