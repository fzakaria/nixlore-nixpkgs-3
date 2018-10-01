From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 11.3.0 -> 11.3.1
Date: Mon, 01 Oct 2018 20:32:39 +0000
Message-ID: <47623.c426052484@nixpkgs.nixlore.dev>
In-Reply-To: <47623@nixpkgs.nixlore.dev>
References: <47623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47623#issuecomment-426052484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47623&attempt_id=f7f9e021-816d-4682-b367-c56d71461558)

Attempted: gitlab-runner

Partial log (click to expand)
```
        /nix/store/l7db75klggfygb0crpbx70rk0c7hgil5-go-1.11/share/go/src/runtime/proc.go:1229
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/pkg/pools
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/vbatts/tar-split/tar/asm
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/sirupsen/logrus
gitlab.com/gitlab-org/gitlab-runner/vendor/gitlab.com/ayufan/golang-cli-helpers
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/pkg/fileutils
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/opencontainers/runc/libcontainer/configs
gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/opencontainers/runc/libcontainer/devices
builder for '/nix/store/rai3xqs7d7xa2qr7jy13x2axcfvfld8s-gitlab-runner-11.3.1.drv' failed with exit code 25
error: build of '/nix/store/rai3xqs7d7xa2qr7jy13x2axcfvfld8s-gitlab-runner-11.3.1.drv' failed
```
