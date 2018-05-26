From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 10.7.0 -> 10.8.0
Date: Sat, 26 May 2018 13:38:17 +0000
Message-ID: <41096.c392262110@nixpkgs.nixlore.dev>
In-Reply-To: <41096@nixpkgs.nixlore.dev>
References: <41096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41096#issuecomment-392262110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41096&attempt_id=022d21ee-e67d-43ed-b327-6e08e1bdf04a)

Attempted: gitlab-runner

Partial log (click to expand)
```
/nix/store/9nfi74jrp76skhhrij3lsn6zwdqny4hf-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/install.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/9nfi74jrp76skhhrij3lsn6zwdqny4hf-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/clear-docker-cache: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/9nfi74jrp76skhhrij3lsn6zwdqny4hf-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/post-install: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/9nfi74jrp76skhhrij3lsn6zwdqny4hf-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/pre-remove: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/9nfi74jrp76skhhrij3lsn6zwdqny4hf-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/changelog2releasepost: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/9nfi74jrp76skhhrij3lsn6zwdqny4hf-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/check_race_conditions: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/9nfi74jrp76skhhrij3lsn6zwdqny4hf-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/codequality: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/9nfi74jrp76skhhrij3lsn6zwdqny4hf-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/tests/test_installation.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/9nfi74jrp76skhhrij3lsn6zwdqny4hf-gitlab-runner-10.8.0/share/go/src/gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/hack/generate-authors.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/b7h0qcfbfpdqgk3nxyqfv95jd8xaxl23-gitlab-runner-10.8.0-bin
```
