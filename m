From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 2.4.0 -> 2.4.1
Date: Wed, 28 Feb 2018 04:40:40 +0000
Message-ID: <36050.c369119621@nixpkgs.nixlore.dev>
In-Reply-To: <36050@nixpkgs.nixlore.dev>
References: <36050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36050#issuecomment-369119621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36050&attempt_id=7454eaf5-0d3c-4ec0-8e74-16e3cbfe82b6)

Partial log (click to expand)
```
/nix/store/4c0y5vi7znbmi1hi8bxkaw2p32pnk4kn-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/github.com/coreos/etcd/test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/4c0y5vi7znbmi1hi8bxkaw2p32pnk4kn-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/4c0y5vi7znbmi1hi8bxkaw2p32pnk4kn-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/4c0y5vi7znbmi1hi8bxkaw2p32pnk4kn-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/4c0y5vi7znbmi1hi8bxkaw2p32pnk4kn-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/4c0y5vi7znbmi1hi8bxkaw2p32pnk4kn-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/google.golang.org/genproto/regen.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/4c0y5vi7znbmi1hi8bxkaw2p32pnk4kn-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/4c0y5vi7znbmi1hi8bxkaw2p32pnk4kn-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-teleport-2.4.1.drv-0 in /nix/store/4c0y5vi7znbmi1hi8bxkaw2p32pnk4kn-teleport-2.4.1...
/nix/store/kp6byd77bjr0k67js1z2a24p8kb81ddb-teleport-2.4.1-bin
```
