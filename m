From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_11: 0.11.5 -> 0.11.6
Date: Tue, 10 Apr 2018 09:23:53 +0000
Message-ID: <38675.c380033733@nixpkgs.nixlore.dev>
In-Reply-To: <38675@nixpkgs.nixlore.dev>
References: <38675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38675#issuecomment-380033733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38675&attempt_id=08bf1660-7be7-4f15-93dd-56b714de4151)

Attempted: terraform_0_11

Partial log (click to expand)
```
/nix/store/hdbg3gi3wwydj3snjfls5j9dxsjfvvdi-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/github.com/fsouza/go-dockerclient/external/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/hdbg3gi3wwydj3snjfls5j9dxsjfvvdi-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/github.com/fsouza/go-dockerclient/travis-scripts/run-tests.bash: interpreter directive changed from "/bin/bash -ex" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -ex"
/nix/store/hdbg3gi3wwydj3snjfls5j9dxsjfvvdi-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/github.com/fsouza/go-dockerclient/travis-scripts/install.bash: interpreter directive changed from "/bin/bash -x" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -x"
/nix/store/hdbg3gi3wwydj3snjfls5j9dxsjfvvdi-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/hdbg3gi3wwydj3snjfls5j9dxsjfvvdi-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/hdbg3gi3wwydj3snjfls5j9dxsjfvvdi-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/hdbg3gi3wwydj3snjfls5j9dxsjfvvdi-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/hdbg3gi3wwydj3snjfls5j9dxsjfvvdi-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -e"
checking for references to /tmp/nix-build-terraform-0.11.6.drv-0 in /nix/store/hdbg3gi3wwydj3snjfls5j9dxsjfvvdi-terraform-0.11.6...
/nix/store/r5lq5jimm752cswvyha8ilrg308kcl6q-terraform-0.11.6-bin
```
