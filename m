From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 0.11 -> 0.12
Date: Sun, 25 Feb 2018 21:35:23 +0000
Message-ID: <35576.c368346856@nixpkgs.nixlore.dev>
In-Reply-To: <35576@nixpkgs.nixlore.dev>
References: <35576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35576#issuecomment-368346856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35576&attempt_id=0ab460bd-a227-4946-900f-66c8e6622ebf)

Partial log (click to expand)
```
/nix/store/9zq2zbd7i8mgjsqiwdllxh4p1iaylhwx-buildah-0.12/share/go/src/github.com/projectatomic/buildah/tests/test_runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9zq2zbd7i8mgjsqiwdllxh4p1iaylhwx-buildah-0.12/share/go/src/github.com/projectatomic/buildah/tests/test_buildah_build_rpm.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9zq2zbd7i8mgjsqiwdllxh4p1iaylhwx-buildah-0.12/share/go/src/github.com/projectatomic/buildah/examples/all-the-things.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -x"
/nix/store/9zq2zbd7i8mgjsqiwdllxh4p1iaylhwx-buildah-0.12/share/go/src/github.com/projectatomic/buildah/examples/copy.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -x"
/nix/store/9zq2zbd7i8mgjsqiwdllxh4p1iaylhwx-buildah-0.12/share/go/src/github.com/projectatomic/buildah/examples/lighttpd.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -x"
/nix/store/9zq2zbd7i8mgjsqiwdllxh4p1iaylhwx-buildah-0.12/share/go/src/github.com/projectatomic/buildah/libdm_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9zq2zbd7i8mgjsqiwdllxh4p1iaylhwx-buildah-0.12/share/go/src/github.com/projectatomic/buildah/ostree_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9zq2zbd7i8mgjsqiwdllxh4p1iaylhwx-buildah-0.12/share/go/src/github.com/projectatomic/buildah/.papr.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-buildah-0.12.drv-0 in /nix/store/9zq2zbd7i8mgjsqiwdllxh4p1iaylhwx-buildah-0.12...
/nix/store/lf2wh1pgn8a1pbs80l99vcnh3jx9y4fl-buildah-0.12-bin
```
