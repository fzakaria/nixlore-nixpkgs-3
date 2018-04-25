From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent3: init at 3.0.1
Date: Wed, 25 Apr 2018 11:05:08 +0000
Message-ID: <39471.c384248982@nixpkgs.nixlore.dev>
In-Reply-To: <39471@nixpkgs.nixlore.dev>
References: <39471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39471#issuecomment-384248982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39471&attempt_id=d7846fd6-37bb-4084-8f80-c0badfa7187d)

Attempted: buildkite-agent2, buildkite-agent3

Partial log (click to expand)
```
/nix/store/zmh94mgnw3xhksjvbq9f1szj1mcxvkqw-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/scripts/check-upstart-conf.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/zmh94mgnw3xhksjvbq9f1szj1mcxvkqw-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/scripts/publish-debian-package.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/zmh94mgnw3xhksjvbq9f1szj1mcxvkqw-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/zmh94mgnw3xhksjvbq9f1szj1mcxvkqw-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/zmh94mgnw3xhksjvbq9f1szj1mcxvkqw-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash -e"
/nix/store/zmh94mgnw3xhksjvbq9f1szj1mcxvkqw-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/zmh94mgnw3xhksjvbq9f1szj1mcxvkqw-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/zmh94mgnw3xhksjvbq9f1szj1mcxvkqw-buildkite-agent-3.0.1/share/go/src/github.com/buildkite/agent/vendor/github.com/kr/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/rnb223h0y54v5s1647h5rfmfg25skab2-buildkite-agent-2.6.10-bin
/nix/store/k0wssbh3zvsnz6sd0y9mwp522lz7xp4f-buildkite-agent-3.0.1-bin
```
