From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 10.5.0 -> 10.6.0
Date: Sun, 25 Mar 2018 13:11:58 +0000
Message-ID: <37761.c375969535@nixpkgs.nixlore.dev>
In-Reply-To: <37761@nixpkgs.nixlore.dev>
References: <37761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37761#issuecomment-375969535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37761&attempt_id=f778c0bb-564d-460f-9f0d-019833c6176a)

Attempted: gitlab-runner

Partial log (click to expand)
```
/nix/store/7xyjb7cr8b92bqhs6vgnwxcj050jbyil-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/alpine/entrypoint: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/7xyjb7cr8b92bqhs6vgnwxcj050jbyil-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-cache: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/7xyjb7cr8b92bqhs6vgnwxcj050jbyil-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-service: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/7xyjb7cr8b92bqhs6vgnwxcj050jbyil-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-build: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/7xyjb7cr8b92bqhs6vgnwxcj050jbyil-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/ubuntu/entrypoint: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/7xyjb7cr8b92bqhs6vgnwxcj050jbyil-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/post-install: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/7xyjb7cr8b92bqhs6vgnwxcj050jbyil-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/clear-docker-cache: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/7xyjb7cr8b92bqhs6vgnwxcj050jbyil-gitlab-runner-10.6.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/pre-remove: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-gitlab-runner-10.6.0.drv-0 in /nix/store/7xyjb7cr8b92bqhs6vgnwxcj050jbyil-gitlab-runner-10.6.0...
/nix/store/iz466grn1zm7gsp0nvw6jhs8gmfdpq24-gitlab-runner-10.6.0-bin
```
