From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent3: init at 3.0.1
Date: Wed, 25 Apr 2018 10:53:18 +0000
Message-ID: <39471.c384246255@nixpkgs.nixlore.dev>
In-Reply-To: <39471@nixpkgs.nixlore.dev>
References: <39471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39471#issuecomment-384246255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39471&attempt_id=e037af0e-d89e-4f22-a045-d95930c9f374)

Attempted: buildkite-agent2, buildkite-agent3

Partial log (click to expand)
```
/nix/store/rfd0ibqb2my6mqrx12mfqp4zpqvlhzwj-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/.buildkite/steps/check-changelog.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/rfd0ibqb2my6mqrx12mfqp4zpqvlhzwj-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/.buildkite/steps/publish-to-s3.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/rfd0ibqb2my6mqrx12mfqp4zpqvlhzwj-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/rfd0ibqb2my6mqrx12mfqp4zpqvlhzwj-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/rfd0ibqb2my6mqrx12mfqp4zpqvlhzwj-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -e"
/nix/store/rfd0ibqb2my6mqrx12mfqp4zpqvlhzwj-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/rfd0ibqb2my6mqrx12mfqp4zpqvlhzwj-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/rfd0ibqb2my6mqrx12mfqp4zpqvlhzwj-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/vendor/github.com/kr/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/12h8kkjhds6qgf5ffll8yx757z9kyxk7-buildkite-agent-2.6.10-bin
/nix/store/bfnl9gz5ad9w2b6nvmdz3x2hyhkhxjv9-buildkite-agent-3.0.1-bin
```
