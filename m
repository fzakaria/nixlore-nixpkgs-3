From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 10.7.0 -> 10.8.0
Date: Sat, 26 May 2018 13:37:08 +0000
Message-ID: <41096.c392262045@nixpkgs.nixlore.dev>
In-Reply-To: <41096@nixpkgs.nixlore.dev>
References: <41096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41096#issuecomment-392262045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41096&attempt_id=d19f90b4-cbc9-48a3-9621-90d00818ccbb)

Attempted: gitlab-runner

Partial log (click to expand)
```
/nix/store/dfsvbkdha4hfr0k2dmsqbzaw2kbz9zk2-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/ci/release_s3: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/dfsvbkdha4hfr0k2dmsqbzaw2kbz9zk2-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/ci/version: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/dfsvbkdha4hfr0k2dmsqbzaw2kbz9zk2-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/alpine/entrypoint: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/dfsvbkdha4hfr0k2dmsqbzaw2kbz9zk2-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-build: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/dfsvbkdha4hfr0k2dmsqbzaw2kbz9zk2-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-cache: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/dfsvbkdha4hfr0k2dmsqbzaw2kbz9zk2-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-service: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/dfsvbkdha4hfr0k2dmsqbzaw2kbz9zk2-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/ubuntu/entrypoint: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/dfsvbkdha4hfr0k2dmsqbzaw2kbz9zk2-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/install.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/dfsvbkdha4hfr0k2dmsqbzaw2kbz9zk2-gitlab-runner-10.8.0...
/nix/store/n9f8agf53cgpcq8binq3x4mhzsnsc4j0-gitlab-runner-10.8.0-bin
```
