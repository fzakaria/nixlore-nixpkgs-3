From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: 2.6.9 -> 2.6.10
Date: Tue, 03 Apr 2018 14:43:37 +0000
Message-ID: <38322.c378275199@nixpkgs.nixlore.dev>
In-Reply-To: <38322@nixpkgs.nixlore.dev>
References: <38322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38322#issuecomment-378275199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38322&attempt_id=3a395cac-6086-4692-a567-7fda1b4e9bac)

Attempted: buildkite-agent

Partial log (click to expand)
```
/nix/store/7m7nf2gkrc3lg96q3cy4vxzkx7iaf8sq-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/scripts/publish-to-s3.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/7m7nf2gkrc3lg96q3cy4vxzkx7iaf8sq-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/templates/0.2/bootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/7m7nf2gkrc3lg96q3cy4vxzkx7iaf8sq-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/templates/1.0-beta.1-6/bootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/7m7nf2gkrc3lg96q3cy4vxzkx7iaf8sq-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/templates/bootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/7m7nf2gkrc3lg96q3cy4vxzkx7iaf8sq-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/7m7nf2gkrc3lg96q3cy4vxzkx7iaf8sq-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/7m7nf2gkrc3lg96q3cy4vxzkx7iaf8sq-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/7m7nf2gkrc3lg96q3cy4vxzkx7iaf8sq-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/7m7nf2gkrc3lg96q3cy4vxzkx7iaf8sq-buildkite-agent-2.6.10/share/go/src/github.com/buildkite/agent/vendor/github.com/kr/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/c60hjgbnv30am2gcff0xfk67iylq9fk8-buildkite-agent-2.6.10-bin
```
