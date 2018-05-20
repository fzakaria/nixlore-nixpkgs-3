From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_11: 0.11.6 -> 0.11.7
Date: Sun, 20 May 2018 19:24:03 +0000
Message-ID: <40819.c390505049@nixpkgs.nixlore.dev>
In-Reply-To: <40819@nixpkgs.nixlore.dev>
References: <40819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40819#issuecomment-390505049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40819&attempt_id=c1b46466-fabf-41cf-a5d4-958b47b3ec63)

Attempted: terragrunt

The following builds were skipped because they don't evaluate on x86_64-linux: terraform0_11, terraform0_11-full

Partial log (click to expand)
```
checking for references to /build in /nix/store/g2f1cb6ck9gf85fzrwvp9068mxqzajkh-terragrunt-0.14.6-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/yi8ci882qd9nwl2zz84y8y76rl5x5j7r-terragrunt-0.14.6
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yi8ci882qd9nwl2zz84y8y76rl5x5j7r-terragrunt-0.14.6
/nix/store/yi8ci882qd9nwl2zz84y8y76rl5x5j7r-terragrunt-0.14.6/share/go/src/github.com/gruntwork-io/terragrunt/scripts/gofmtcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yi8ci882qd9nwl2zz84y8y76rl5x5j7r-terragrunt-0.14.6/share/go/src/github.com/gruntwork-io/terragrunt/testdata/test_exit_code.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -e"
/nix/store/yi8ci882qd9nwl2zz84y8y76rl5x5j7r-terragrunt-0.14.6/share/go/src/github.com/gruntwork-io/terragrunt/testdata/test_sigint_wait.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -e"
/nix/store/yi8ci882qd9nwl2zz84y8y76rl5x5j7r-terragrunt-0.14.6/share/go/src/github.com/gruntwork-io/terragrunt/testdata/test_sigint_multiple.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/yi8ci882qd9nwl2zz84y8y76rl5x5j7r-terragrunt-0.14.6...
/nix/store/g2f1cb6ck9gf85fzrwvp9068mxqzajkh-terragrunt-0.14.6-bin
```
