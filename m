From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 10.8.0 -> 11.0.0
Date: Sun, 24 Jun 2018 22:31:56 +0000
Message-ID: <42391.c399793006@nixpkgs.nixlore.dev>
In-Reply-To: <42391@nixpkgs.nixlore.dev>
References: <42391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42391#issuecomment-399793006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42391&attempt_id=df6fc735-398a-471d-b6c6-153804ac22ad)

Attempted: gitlab-runner

Partial log (click to expand)
```
/nix/store/c3jyvgmr8ff4b0b97lj5jyk86xsj9zx6-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/alpine/entrypoint: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/c3jyvgmr8ff4b0b97lj5jyk86xsj9zx6-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-cache: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/c3jyvgmr8ff4b0b97lj5jyk86xsj9zx6-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-service: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/c3jyvgmr8ff4b0b97lj5jyk86xsj9zx6-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/build/gitlab-runner-build: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/c3jyvgmr8ff4b0b97lj5jyk86xsj9zx6-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/dockerfiles/ubuntu/entrypoint: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/c3jyvgmr8ff4b0b97lj5jyk86xsj9zx6-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/post-install: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/c3jyvgmr8ff4b0b97lj5jyk86xsj9zx6-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/clear-docker-cache: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/c3jyvgmr8ff4b0b97lj5jyk86xsj9zx6-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/pre-remove: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/c3jyvgmr8ff4b0b97lj5jyk86xsj9zx6-gitlab-runner-11.0.0...
/nix/store/g43q370nwsy3k0kynz49rz6lsv1vnbys-gitlab-runner-11.0.0-bin
```
