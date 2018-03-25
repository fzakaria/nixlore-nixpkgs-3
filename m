From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 10.5.0 -> 10.6.0
Date: Sun, 25 Mar 2018 13:15:27 +0000
Message-ID: <37761.c375969740@nixpkgs.nixlore.dev>
In-Reply-To: <37761@nixpkgs.nixlore.dev>
References: <37761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37761#issuecomment-375969740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37761&attempt_id=3fa3b4ae-3aa0-46f5-a82e-f2a43fb1a8ac)

Attempted: gitlab-runner

Partial log (click to expand)
```
/nix/store/ais361h5c3ykqyzw10xj1wf9g4qrdmkx-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/clear-docker-cache: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/ais361h5c3ykqyzw10xj1wf9g4qrdmkx-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/post-install: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/ais361h5c3ykqyzw10xj1wf9g4qrdmkx-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/pre-remove: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/ais361h5c3ykqyzw10xj1wf9g4qrdmkx-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/changelog2releasepost: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/ais361h5c3ykqyzw10xj1wf9g4qrdmkx-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/check_race_conditions: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/ais361h5c3ykqyzw10xj1wf9g4qrdmkx-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/codequality: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/ais361h5c3ykqyzw10xj1wf9g4qrdmkx-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/tests/test_installation.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/ais361h5c3ykqyzw10xj1wf9g4qrdmkx-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/hack/generate-authors.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ais361h5c3ykqyzw10xj1wf9g4qrdmkx-gitlab-runner-10.6.0...
/nix/store/nq792lvalpmm6y1adhqm7idgbayvx87n-gitlab-runner-10.6.0-bin
```
