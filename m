From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: init at 0.11
Date: Mon, 12 Feb 2018 11:43:13 +0000
Message-ID: <34887.c364899381@nixpkgs.nixlore.dev>
In-Reply-To: <34887@nixpkgs.nixlore.dev>
References: <34887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34887#issuecomment-364899381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34887&attempt_id=6bc07dd8-a864-43d1-888d-c27b836c3c7a)

Partial log (click to expand)
```
/nix/store/i3fmihm3k31q788rjllkk9pxijlvd0sh-buildah-0.11/share/go/src/github.com/projectatomic/buildah/ostree_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/i3fmihm3k31q788rjllkk9pxijlvd0sh-buildah-0.11/share/go/src/github.com/projectatomic/buildah/selinux_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/i3fmihm3k31q788rjllkk9pxijlvd0sh-buildah-0.11/share/go/src/github.com/projectatomic/buildah/tests/test_buildah_build_rpm.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/i3fmihm3k31q788rjllkk9pxijlvd0sh-buildah-0.11/share/go/src/github.com/projectatomic/buildah/tests/test_runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/i3fmihm3k31q788rjllkk9pxijlvd0sh-buildah-0.11/share/go/src/github.com/projectatomic/buildah/tests/validate/git-validation.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/i3fmihm3k31q788rjllkk9pxijlvd0sh-buildah-0.11/share/go/src/github.com/projectatomic/buildah/tests/validate/gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/i3fmihm3k31q788rjllkk9pxijlvd0sh-buildah-0.11/share/go/src/github.com/projectatomic/buildah/tests/validate/gometalinter.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/i3fmihm3k31q788rjllkk9pxijlvd0sh-buildah-0.11/share/go/src/github.com/projectatomic/buildah/tests/validate/govet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/i3fmihm3k31q788rjllkk9pxijlvd0sh-buildah-0.11...
/nix/store/lj50dbybx0a0clh53w8ikfff8qj8kngz-buildah-0.11-bin
```
