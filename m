From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [18.09] Gitlab 11.5.0
Date: Wed, 28 Nov 2018 22:36:05 +0000
Message-ID: <51072.c442631670@nixpkgs.nixlore.dev>
In-Reply-To: <51072@nixpkgs.nixlore.dev>
References: <51072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51072#issuecomment-442631670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51072&attempt_id=500738d4-8642-47e0-8a45-7bcb024c4206)

Attempted: gitaly, gitlab, gitlab-runner, gitlab-shell, gitlab-workhorse

Partial log (click to expand)
```
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/registry/storage/cache
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/registry/storage/cache/memory
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/prometheus/client_model/go
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/matttproud/golang_protobuf_extensions/pbutil
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/registry/client
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/registry/client/auth
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/pkg/jsonmessage
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/pkg/httputils
builder for '/nix/store/24mk5wv9w8w8z0s1mbsqc41wbi65pjp8-gitlab-runner-11.5.0.drv' failed with exit code 29
error: build of '/nix/store/24mk5wv9w8w8z0s1mbsqc41wbi65pjp8-gitlab-runner-11.5.0.drv' failed
```
