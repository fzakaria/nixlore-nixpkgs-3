From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 11.3.4 -> 11.4.0 (plus related)
Date: Tue, 23 Oct 2018 10:50:14 +0000
Message-ID: <48870.c432197820@nixpkgs.nixlore.dev>
In-Reply-To: <48870@nixpkgs.nixlore.dev>
References: <48870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48870#issuecomment-432197820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48870&attempt_id=0dbcbf26-d46e-4a2d-a2e9-5f374c4db584)

Attempted: gitaly, gitlab, gitlab-runner, gitlab-workhorse

Partial log (click to expand)
```
created by cmd/compile/internal/gc.parseFiles
        /nix/store/dx05isnz54xqw03sm2vzi35nfl0i41dp-go-1.11/share/go/src/cmd/compile/internal/gc/noder.go:38 +0x180
gitlab.com/gitlab-org/gitlab-runner/vendor/golang.org/x/net/proxy
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/pkg/homedir
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/go-connections/sockets
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/machine/commands/mcndirs
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/prometheus/client_model/go
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/matttproud/golang_protobuf_extensions/pbutil
builder for '/nix/store/qsz2acxks1zv5i0hy3c5jl1i0gwa947l-gitlab-runner-11.4.0.drv' failed with exit code 28
error: build of '/nix/store/qsz2acxks1zv5i0hy3c5jl1i0gwa947l-gitlab-runner-11.4.0.drv' failed
```
