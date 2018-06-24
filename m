From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 10.8.0 -> 11.0.0
Date: Sun, 24 Jun 2018 22:46:59 +0000
Message-ID: <42391.c399794517@nixpkgs.nixlore.dev>
In-Reply-To: <42391@nixpkgs.nixlore.dev>
References: <42391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42391#issuecomment-399794517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42391&attempt_id=923359b1-ebbb-4bcf-b200-ffb9f4414f14)

Attempted: gitlab-runner

Partial log (click to expand)
```
/nix/store/nl63vklb4bi3fdif6d42i7h4xyrsssck-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/install.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/nl63vklb4bi3fdif6d42i7h4xyrsssck-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/clear-docker-cache: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/nl63vklb4bi3fdif6d42i7h4xyrsssck-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/post-install: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/nl63vklb4bi3fdif6d42i7h4xyrsssck-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/pre-remove: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/nl63vklb4bi3fdif6d42i7h4xyrsssck-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/changelog2releasepost: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/nl63vklb4bi3fdif6d42i7h4xyrsssck-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/check_race_conditions: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/nl63vklb4bi3fdif6d42i7h4xyrsssck-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/codequality: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/nl63vklb4bi3fdif6d42i7h4xyrsssck-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/tests/test_installation.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/nl63vklb4bi3fdif6d42i7h4xyrsssck-gitlab-runner-11.0.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/hack/generate-authors.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/5rs08ipfjhgi81gkhddsh2k6b2gzw8h7-gitlab-runner-11.0.0-bin
```
