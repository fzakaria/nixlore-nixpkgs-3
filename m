From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [18.09] Gitlab 11.5.0
Date: Thu, 29 Nov 2018 20:24:29 +0000
Message-ID: <51072.c442980435@nixpkgs.nixlore.dev>
In-Reply-To: <51072@nixpkgs.nixlore.dev>
References: <51072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51072#issuecomment-442980435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51072&attempt_id=c7e4ef7b-f69d-4245-9c39-4f76cd861d8a)

Attempted: gitlab-runner

Partial log (click to expand)
```
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/pkg/pools
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/vbatts/tar-split/tar/asm
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/api/types/reference
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/registry/api/v2
gitlab.com/gitlab-org/gitlab-runner/vendor/gitlab.com/ayufan/golang-cli-helpers
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/prometheus/client_model/go
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/matttproud/golang_protobuf_extensions/pbutil
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/prometheus/common/expfmt
builder for '/nix/store/24mk5wv9w8w8z0s1mbsqc41wbi65pjp8-gitlab-runner-11.5.0.drv' failed with exit code 27
error: build of '/nix/store/24mk5wv9w8w8z0s1mbsqc41wbi65pjp8-gitlab-runner-11.5.0.drv' failed
```
