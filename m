From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner-v1: remove v1 package
Date: Mon, 01 Oct 2018 21:32:31 +0000
Message-ID: <47624.c426070515@nixpkgs.nixlore.dev>
In-Reply-To: <47624@nixpkgs.nixlore.dev>
References: <47624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47624#issuecomment-426070515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47624&attempt_id=6e1484bf-4049-4761-90a2-abd62ebe3fe4)

Attempted: gitlab-runner

Partial log (click to expand)
```
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/opencontainers/runc/libcontainer/devices
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/oci
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/prometheus/client_model/go
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/matttproud/golang_protobuf_extensions/pbutil
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/registry/storage/cache
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/registry/storage/cache/memory
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/registry/client
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/registry/client/auth
builder for '/nix/store/qgqbsk4374pgv62v98hy6xdb78g4b9gk-gitlab-runner-11.3.1.drv' failed with exit code 24
error: build of '/nix/store/qgqbsk4374pgv62v98hy6xdb78g4b9gk-gitlab-runner-11.3.1.drv' failed
```
