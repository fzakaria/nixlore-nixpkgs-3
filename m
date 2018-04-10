From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_11: 0.11.5 -> 0.11.6
Date: Tue, 10 Apr 2018 09:42:28 +0000
Message-ID: <38675.c380039256@nixpkgs.nixlore.dev>
In-Reply-To: <38675@nixpkgs.nixlore.dev>
References: <38675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38675#issuecomment-380039256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38675&attempt_id=0d37cb6a-40ff-4ca2-8971-aabf2ef7119a)

Attempted: terraform_0_11

Partial log (click to expand)
```
/nix/store/ach2k98dksq1x373hjji0zvcrgk2xs8j-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/github.com/fsouza/go-dockerclient/travis-scripts/run-tests.bash: interpreter directive changed from "/bin/bash -ex" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash -ex"
/nix/store/ach2k98dksq1x373hjji0zvcrgk2xs8j-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash -e"
/nix/store/ach2k98dksq1x373hjji0zvcrgk2xs8j-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/github.com/posener/complete/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/ach2k98dksq1x373hjji0zvcrgk2xs8j-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/github.com/ulikunitz/xz/make-docs: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/ach2k98dksq1x373hjji0zvcrgk2xs8j-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/ach2k98dksq1x373hjji0zvcrgk2xs8j-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/ach2k98dksq1x373hjji0zvcrgk2xs8j-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash -e"
/nix/store/ach2k98dksq1x373hjji0zvcrgk2xs8j-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/ach2k98dksq1x373hjji0zvcrgk2xs8j-terraform-0.11.6/share/go/src/github.com/hashicorp/terraform/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/4fqabwqg26rzi62d6y3vg24ab30mf3li-terraform-0.11.6-bin
```
