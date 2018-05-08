From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.4.6 -> 2.5.1
Date: Tue, 08 May 2018 20:51:39 +0000
Message-ID: <40172.c387538455@nixpkgs.nixlore.dev>
In-Reply-To: <40172@nixpkgs.nixlore.dev>
References: <40172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40172#issuecomment-387538455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40172&attempt_id=47aa561d-e234-4397-9fbf-fdfd1f3d226e)

Attempted: singularity

Partial log (click to expand)
```
/nix/store/99k5dka257hf84cndg3n0hgwj53rin84-singularity-2.5.1/libexec/singularity/cli/image.export.exec: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/99k5dka257hf84cndg3n0hgwj53rin84-singularity-2.5.1/libexec/singularity/helpers/image.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/99k5dka257hf84cndg3n0hgwj53rin84-singularity-2.5.1/libexec/singularity/helpers/apps/list.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/99k5dka257hf84cndg3n0hgwj53rin84-singularity-2.5.1/libexec/singularity/helpers/inspect.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/99k5dka257hf84cndg3n0hgwj53rin84-singularity-2.5.1/libexec/singularity/helpers/check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/99k5dka257hf84cndg3n0hgwj53rin84-singularity-2.5.1/libexec/singularity/helpers/help.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/99k5dka257hf84cndg3n0hgwj53rin84-singularity-2.5.1/libexec/singularity/image-handler.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/99k5dka257hf84cndg3n0hgwj53rin84-singularity-2.5.1/bin/singularity: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/99k5dka257hf84cndg3n0hgwj53rin84-singularity-2.5.1/bin/run-singularity: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/99k5dka257hf84cndg3n0hgwj53rin84-singularity-2.5.1
```
