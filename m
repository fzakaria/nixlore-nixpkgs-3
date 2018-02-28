From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 0.6.2 -> 0.7.1
Date: Wed, 28 Feb 2018 02:30:41 +0000
Message-ID: <35923.c369100112@nixpkgs.nixlore.dev>
In-Reply-To: <35923@nixpkgs.nixlore.dev>
References: <35923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35923#issuecomment-369100112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35923&attempt_id=fc6aed87-18f2-444c-85ed-9040e8f86286)

Partial log (click to expand)
```
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/github.com/prometheus/procfs/ttar: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/github.com/posener/complete/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-nomad-0.7.1.drv-0 in /nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1...
/nix/store/glm49diswdg3qi1vxpffqmdrzmkykvqj-nomad-0.7.1-bin
```
