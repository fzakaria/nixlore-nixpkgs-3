From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-machine: 0.13.0 -> 0.14.0
Date: Sat, 17 Mar 2018 19:32:12 +0000
Message-ID: <36803.c373946653@nixpkgs.nixlore.dev>
In-Reply-To: <36803@nixpkgs.nixlore.dev>
References: <36803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36803#issuecomment-373946653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36803&attempt_id=24fec4c9-9a5c-4a55-92bd-8ac5e5cc39a0)

Attempted: docker-machine

Partial log (click to expand)
```
/nix/store/qpw4j7n0s2klay5gqnysf022fhljpjbn-machine-0.14.0/share/go/src/github.com/docker/machine/script/validate-dco: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qpw4j7n0s2klay5gqnysf022fhljpjbn-machine-0.14.0/share/go/src/github.com/docker/machine/test/integration/run-bats.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qpw4j7n0s2klay5gqnysf022fhljpjbn-machine-0.14.0/share/go/src/github.com/docker/machine/vendor/github.com/docker/docker/hack/generate-authors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qpw4j7n0s2klay5gqnysf022fhljpjbn-machine-0.14.0/share/go/src/github.com/docker/machine/vendor/github.com/vmware/govmomi/scripts/contributors.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qpw4j7n0s2klay5gqnysf022fhljpjbn-machine-0.14.0/share/go/src/github.com/docker/machine/vendor/github.com/vmware/govmomi/scripts/license.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qpw4j7n0s2klay5gqnysf022fhljpjbn-machine-0.14.0/share/go/src/github.com/docker/machine/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qpw4j7n0s2klay5gqnysf022fhljpjbn-machine-0.14.0/share/go/src/github.com/docker/machine/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qpw4j7n0s2klay5gqnysf022fhljpjbn-machine-0.14.0/share/go/src/github.com/docker/machine/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/qpw4j7n0s2klay5gqnysf022fhljpjbn-machine-0.14.0...
/nix/store/yrnln9r1l11mss1vzij8r2bfj5dm1qb2-machine-0.14.0-bin
```
