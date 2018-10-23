From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 11.3.1 -> 11.4.0
Date: Tue, 23 Oct 2018 10:38:20 +0000
Message-ID: <48867.c432194284@nixpkgs.nixlore.dev>
In-Reply-To: <48867@nixpkgs.nixlore.dev>
References: <48867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48867#issuecomment-432194284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48867&attempt_id=7055fde5-c2de-49a1-880d-3f29c9b18f56)

Attempted: gitlab-runner

Partial log (click to expand)
```
        /nix/store/dx05isnz54xqw03sm2vzi35nfl0i41dp-go-1.11/share/go/src/runtime/asm_arm64.s:1114 +0x4 fp=0x40000de7d0 sp=0x40000de7d0 pc=0x61f34
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/distribution/reference
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/pkg/pools
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/api/types/reference
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/prometheus/client_model/go
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/matttproud/golang_protobuf_extensions/pbutil
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/prometheus/common/expfmt
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/pkg/jsonmessage
builder for '/nix/store/qsz2acxks1zv5i0hy3c5jl1i0gwa947l-gitlab-runner-11.4.0.drv' failed with exit code 26
error: build of '/nix/store/qsz2acxks1zv5i0hy3c5jl1i0gwa947l-gitlab-runner-11.4.0.drv' failed
```
