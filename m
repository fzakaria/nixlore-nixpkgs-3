From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 10.7.0 -> 10.8.0
Date: Sat, 26 May 2018 13:33:42 +0000
Message-ID: <41096.c392261825@nixpkgs.nixlore.dev>
In-Reply-To: <41096@nixpkgs.nixlore.dev>
References: <41096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41096#issuecomment-392261825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41096&attempt_id=b4309a82-5e3a-4ac2-b5af-9f9fe2e82239)

Attempted: gitlab-runner

Partial log (click to expand)
```
/nix/store/w0rb41ngaampphh6g0qp3innadld47mq-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/changelog2releasepost: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/w0rb41ngaampphh6g0qp3innadld47mq-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/codequality: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/w0rb41ngaampphh6g0qp3innadld47mq-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/check_race_conditions: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/w0rb41ngaampphh6g0qp3innadld47mq-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-cache: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/w0rb41ngaampphh6g0qp3innadld47mq-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-service: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/w0rb41ngaampphh6g0qp3innadld47mq-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-build: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/w0rb41ngaampphh6g0qp3innadld47mq-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/ubuntu/entrypoint: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/w0rb41ngaampphh6g0qp3innadld47mq-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/alpine/entrypoint: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/w0rb41ngaampphh6g0qp3innadld47mq-gitlab-runner-10.8.0...
/nix/store/kaji751awp3bxd8lv5gv5gqf0y8mik5l-gitlab-runner-10.8.0-bin
```
