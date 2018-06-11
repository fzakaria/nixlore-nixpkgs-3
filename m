From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.2.0 -> 1.2.4
Date: Mon, 11 Jun 2018 16:42:43 +0000
Message-ID: <41842.c396307798@nixpkgs.nixlore.dev>
In-Reply-To: <41842@nixpkgs.nixlore.dev>
References: <41842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41842#issuecomment-396307798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41842&attempt_id=dd4f710b-3328-4c1f-afad-310c4f19aa87)

Attempted: packer

Partial log (click to expand)
```
/nix/store/v2zaldmrm4b1g3rhi46yj616d0pfh8ck-packer-1.2.4/share/go/src/github.com/hashicorp/packer/test/fixtures/provisioner-shell/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/v2zaldmrm4b1g3rhi46yj616d0pfh8ck-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/github.com/ChrisTrenkamp/goxpath/coverage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/v2zaldmrm4b1g3rhi46yj616d0pfh8ck-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/github.com/posener/complete/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/v2zaldmrm4b1g3rhi46yj616d0pfh8ck-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/v2zaldmrm4b1g3rhi46yj616d0pfh8ck-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/v2zaldmrm4b1g3rhi46yj616d0pfh8ck-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/v2zaldmrm4b1g3rhi46yj616d0pfh8ck-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/v2zaldmrm4b1g3rhi46yj616d0pfh8ck-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash -e"
/nix/store/v2zaldmrm4b1g3rhi46yj616d0pfh8ck-packer-1.2.4/share/go/src/github.com/hashicorp/packer/website/scripts/deploy.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/8k5bigrb78ls7xd1w3jxagxibh6lxfp6-packer-1.2.4-bin
```
