From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 10.6.0 -> 10.7.1
Date: Wed, 02 May 2018 18:20:39 +0000
Message-ID: <39870.c386073180@nixpkgs.nixlore.dev>
In-Reply-To: <39870@nixpkgs.nixlore.dev>
References: <39870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39870#issuecomment-386073180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39870&attempt_id=f93fc43b-27df-4c23-84f0-29e7dbb0b825)

Attempted: gitlab-runner

Partial log (click to expand)
```
/nix/store/igwnphczfjaxlg1yw1qna2y71f1bi603-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/changelog2releasepost: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/igwnphczfjaxlg1yw1qna2y71f1bi603-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/install.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/igwnphczfjaxlg1yw1qna2y71f1bi603-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/ubuntu/entrypoint: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/igwnphczfjaxlg1yw1qna2y71f1bi603-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-cache: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/igwnphczfjaxlg1yw1qna2y71f1bi603-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-service: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/igwnphczfjaxlg1yw1qna2y71f1bi603-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-build: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/igwnphczfjaxlg1yw1qna2y71f1bi603-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/alpine/entrypoint: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/igwnphczfjaxlg1yw1qna2y71f1bi603-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/tests/test_installation.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/igwnphczfjaxlg1yw1qna2y71f1bi603-gitlab-runner-10.7.1...
/nix/store/s430c4aay22ijw0np5f029hl5qql9d9f-gitlab-runner-10.7.1-bin
```
