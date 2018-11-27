From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [18.09] Gitlab 11.5.0
Date: Tue, 27 Nov 2018 13:17:42 +0000
Message-ID: <51072.c442054687@nixpkgs.nixlore.dev>
In-Reply-To: <51072@nixpkgs.nixlore.dev>
References: <51072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51072#issuecomment-442054687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51072&attempt_id=7e3a496d-1039-4845-ae65-5af8cafbab35)

Attempted: gitaly, gitlab, gitlab-runner, gitlab-shell, gitlab-workhorse

Partial log (click to expand)
```
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/oci
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/registry/storage/cache
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/registry/storage/cache/memory
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/registry/client
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/registry/client/auth
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/pkg/jsonmessage
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/pkg/httputils
builder for '/nix/store/24mk5wv9w8w8z0s1mbsqc41wbi65pjp8-gitlab-runner-11.5.0.drv' failed with exit code 28
error: build of '/nix/store/1qpdv9xpr8c850p14lx5idq4ysxhmnl7-gitaly-0.129.0.drv', '/nix/store/24mk5wv9w8w8z0s1mbsqc41wbi65pjp8-gitlab-runner-11.5.0.drv', '/nix/store/gm93lky6f5p0hxqa16k56ckxkcc9n8xz-gitlab-11.5.0.drv' failed
```
