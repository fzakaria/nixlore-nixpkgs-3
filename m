From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: add missing file dependency
Date: Wed, 09 May 2018 08:33:57 +0000
Message-ID: <40192.c387664792@nixpkgs.nixlore.dev>
In-Reply-To: <40192@nixpkgs.nixlore.dev>
References: <40192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40192#issuecomment-387664792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40192&attempt_id=2aacf1ca-52bd-4516-8755-cbc7016a84ea)

Attempted: singularity

Partial log (click to expand)
```
/nix/store/sr4igpdj53f6p4c7scmj8rd39990zmz6-singularity-2.5.1/libexec/singularity/cli/image.export.exec: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/sr4igpdj53f6p4c7scmj8rd39990zmz6-singularity-2.5.1/libexec/singularity/helpers/image.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/sr4igpdj53f6p4c7scmj8rd39990zmz6-singularity-2.5.1/libexec/singularity/helpers/apps/list.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/sr4igpdj53f6p4c7scmj8rd39990zmz6-singularity-2.5.1/libexec/singularity/helpers/inspect.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/sr4igpdj53f6p4c7scmj8rd39990zmz6-singularity-2.5.1/libexec/singularity/helpers/check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/sr4igpdj53f6p4c7scmj8rd39990zmz6-singularity-2.5.1/libexec/singularity/helpers/help.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/sr4igpdj53f6p4c7scmj8rd39990zmz6-singularity-2.5.1/libexec/singularity/image-handler.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/sr4igpdj53f6p4c7scmj8rd39990zmz6-singularity-2.5.1/bin/singularity: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/sr4igpdj53f6p4c7scmj8rd39990zmz6-singularity-2.5.1/bin/run-singularity: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/sr4igpdj53f6p4c7scmj8rd39990zmz6-singularity-2.5.1
```
