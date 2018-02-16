From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildkite-agent: 2.1.13 -> 2.6.9
Date: Fri, 16 Feb 2018 18:13:06 +0000
Message-ID: <35034.c366314693@nixpkgs.nixlore.dev>
In-Reply-To: <35034@nixpkgs.nixlore.dev>
References: <35034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35034#issuecomment-366314693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35034&attempt_id=016d7b0b-f539-48fc-bfbc-519db74d0277)

Partial log (click to expand)
```
/nix/store/yqkjwjwpqn9nvr966lp2pi4jbga853mb-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/scripts/utils/publish-debian-package.sh: interpreter directive changed from "/bin/bash" to "/nix/store/03pdhzb1qlgn4jil6kbxy75dcqpd1m1a-bash-4.4-p12/bin/bash"
/nix/store/yqkjwjwpqn9nvr966lp2pi4jbga853mb-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/templates/0.2/bootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/03pdhzb1qlgn4jil6kbxy75dcqpd1m1a-bash-4.4-p12/bin/bash"
/nix/store/yqkjwjwpqn9nvr966lp2pi4jbga853mb-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/templates/1.0-beta.1-6/bootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/03pdhzb1qlgn4jil6kbxy75dcqpd1m1a-bash-4.4-p12/bin/bash"
/nix/store/yqkjwjwpqn9nvr966lp2pi4jbga853mb-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/templates/bootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/03pdhzb1qlgn4jil6kbxy75dcqpd1m1a-bash-4.4-p12/bin/bash"
/nix/store/yqkjwjwpqn9nvr966lp2pi4jbga853mb-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/vendor/github.com/kr/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/03pdhzb1qlgn4jil6kbxy75dcqpd1m1a-bash-4.4-p12/bin/bash"
/nix/store/yqkjwjwpqn9nvr966lp2pi4jbga853mb-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/03pdhzb1qlgn4jil6kbxy75dcqpd1m1a-bash-4.4-p12/bin/bash"
/nix/store/yqkjwjwpqn9nvr966lp2pi4jbga853mb-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/03pdhzb1qlgn4jil6kbxy75dcqpd1m1a-bash-4.4-p12/bin/bash"
/nix/store/yqkjwjwpqn9nvr966lp2pi4jbga853mb-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/03pdhzb1qlgn4jil6kbxy75dcqpd1m1a-bash-4.4-p12/bin/bash"
/nix/store/yqkjwjwpqn9nvr966lp2pi4jbga853mb-buildkite-agent-2.6.9/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/03pdhzb1qlgn4jil6kbxy75dcqpd1m1a-bash-4.4-p12/bin/bash"
/nix/store/l7wri8vqcyg6i5gk119505zf97wrpis0-buildkite-agent-2.6.9-bin
```
