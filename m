From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 10.8.0 -> 11.0.0
Date: Sun, 24 Jun 2018 22:33:03 +0000
Message-ID: <42391.c399793121@nixpkgs.nixlore.dev>
In-Reply-To: <42391@nixpkgs.nixlore.dev>
References: <42391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42391#issuecomment-399793121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42391&attempt_id=b9be7316-e8c6-4d9f-8033-08c573b3ceaa)

Attempted: gitlab-runner

Partial log (click to expand)
```
/nix/store/9n4b467m9pnj3s1gh3r32vwdinkr1lya-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/clear-docker-cache: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/9n4b467m9pnj3s1gh3r32vwdinkr1lya-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/post-install: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/9n4b467m9pnj3s1gh3r32vwdinkr1lya-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/pre-remove: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/9n4b467m9pnj3s1gh3r32vwdinkr1lya-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/changelog2releasepost: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/9n4b467m9pnj3s1gh3r32vwdinkr1lya-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/check_race_conditions: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/9n4b467m9pnj3s1gh3r32vwdinkr1lya-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/codequality: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/9n4b467m9pnj3s1gh3r32vwdinkr1lya-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/tests/test_installation.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/9n4b467m9pnj3s1gh3r32vwdinkr1lya-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/hack/generate-authors.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/9n4b467m9pnj3s1gh3r32vwdinkr1lya-gitlab-runner-11.0.0...
/nix/store/4w0zvbyj8naasnpgs55cqxcb6ch6msyg-gitlab-runner-11.0.0-bin
```
