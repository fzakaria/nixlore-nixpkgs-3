From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: 2.6.9 -> 2.6.10
Date: Tue, 03 Apr 2018 14:41:27 +0000
Message-ID: <38322.c378274441@nixpkgs.nixlore.dev>
In-Reply-To: <38322@nixpkgs.nixlore.dev>
References: <38322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38322#issuecomment-378274441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38322&attempt_id=563e7e73-fcaf-484d-82c4-68ba4b5a2580)

Attempted: buildkite-agent

Partial log (click to expand)
```
/nix/store/6snn25km0dz4ifdvdwxh6s7v47l0hw8l-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/scripts/utils/publish-debian-package.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/6snn25km0dz4ifdvdwxh6s7v47l0hw8l-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/templates/0.2/bootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/6snn25km0dz4ifdvdwxh6s7v47l0hw8l-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/templates/1.0-beta.1-6/bootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/6snn25km0dz4ifdvdwxh6s7v47l0hw8l-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/templates/bootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/6snn25km0dz4ifdvdwxh6s7v47l0hw8l-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/vendor/github.com/kr/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/6snn25km0dz4ifdvdwxh6s7v47l0hw8l-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/6snn25km0dz4ifdvdwxh6s7v47l0hw8l-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/6snn25km0dz4ifdvdwxh6s7v47l0hw8l-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/6snn25km0dz4ifdvdwxh6s7v47l0hw8l-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/4ylz74342mcxpqh0w01lzmiqqgawhpl5-buildkite-agent-2.6.10-bin
```
