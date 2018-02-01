From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: enable building on darwin
Date: Thu, 01 Feb 2018 10:30:39 +0000
Message-ID: <34488.c362224512@nixpkgs.nixlore.dev>
In-Reply-To: <34488@nixpkgs.nixlore.dev>
References: <34488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34488#issuecomment-362224512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34488&attempt_id=none)

Partial log (click to expand)
```
/nix/store/j02r81jk87xmj5sq214943i6ds741ywr-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/scripts/publish-to-s3.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash"
/nix/store/j02r81jk87xmj5sq214943i6ds741ywr-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/templates/0.2/bootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash"
/nix/store/j02r81jk87xmj5sq214943i6ds741ywr-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/templates/1.0-beta.1-6/bootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash"
/nix/store/j02r81jk87xmj5sq214943i6ds741ywr-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/templates/bootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash"
/nix/store/j02r81jk87xmj5sq214943i6ds741ywr-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash"
/nix/store/j02r81jk87xmj5sq214943i6ds741ywr-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash"
/nix/store/j02r81jk87xmj5sq214943i6ds741ywr-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash"
/nix/store/j02r81jk87xmj5sq214943i6ds741ywr-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash"
/nix/store/j02r81jk87xmj5sq214943i6ds741ywr-buildkite-agent-2.6.6/share/go/src/github.com/buildkite/agent/vendor/github.com/kr/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash"
/nix/store/p58wf8gd2gfmwdq0sl12k1q7038rgy6n-buildkite-agent-2.6.6-bin
```
