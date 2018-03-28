From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform: Wrap PATH of propagatedBuildInputs
Date: Wed, 28 Mar 2018 01:32:03 +0000
Message-ID: <37861.c376730024@nixpkgs.nixlore.dev>
In-Reply-To: <37861@nixpkgs.nixlore.dev>
References: <37861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37861#issuecomment-376730024
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37861&attempt_id=78faf4cb-9ec2-4f9c-ab6e-f020880f8fb8)

Attempted: terraform

Partial log (click to expand)
```
/nix/store/93a41i8m32zgyii73qyqfpfa2g12np95-terraform-0.11.4/share/go/src/github.com/hashicorp/terraform/vendor/github.com/ChrisTrenkamp/goxpath/coverage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/93a41i8m32zgyii73qyqfpfa2g12np95-terraform-0.11.4/share/go/src/github.com/hashicorp/terraform/vendor/github.com/posener/complete/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/93a41i8m32zgyii73qyqfpfa2g12np95-terraform-0.11.4/share/go/src/github.com/hashicorp/terraform/vendor/github.com/ulikunitz/xz/make-docs: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/93a41i8m32zgyii73qyqfpfa2g12np95-terraform-0.11.4/share/go/src/github.com/hashicorp/terraform/vendor/github.com/fsouza/go-dockerclient/travis-scripts/run-tests.bash: interpreter directive changed from "/bin/bash -ex" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -ex"
/nix/store/93a41i8m32zgyii73qyqfpfa2g12np95-terraform-0.11.4/share/go/src/github.com/hashicorp/terraform/vendor/github.com/fsouza/go-dockerclient/travis-scripts/install.bash: interpreter directive changed from "/bin/bash -x" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -x"
/nix/store/93a41i8m32zgyii73qyqfpfa2g12np95-terraform-0.11.4/share/go/src/github.com/hashicorp/terraform/vendor/github.com/fsouza/go-dockerclient/external/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/93a41i8m32zgyii73qyqfpfa2g12np95-terraform-0.11.4/share/go/src/github.com/hashicorp/terraform/vendor/github.com/fsouza/go-dockerclient/external/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/93a41i8m32zgyii73qyqfpfa2g12np95-terraform-0.11.4/share/go/src/github.com/hashicorp/terraform/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/93a41i8m32zgyii73qyqfpfa2g12np95-terraform-0.11.4...
/nix/store/j37dvmslmkd7gdad32gk97010sgfmq9c-terraform-0.11.4-bin
```
