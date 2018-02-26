From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aptly: 1.1.1 -> 1.2.0
Date: Mon, 26 Feb 2018 10:13:59 +0000
Message-ID: <35501.c368452501@nixpkgs.nixlore.dev>
In-Reply-To: <35501@nixpkgs.nixlore.dev>
References: <35501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35501#issuecomment-368452501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35501&attempt_id=35bc7d11-272a-4a4d-b2c2-cb9484e9a3d0)

Partial log (click to expand)
```
/nix/store/9lvhqgj1yfgdpll1ah4lvnarn7qdw9lx-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9lvhqgj1yfgdpll1ah4lvnarn7qdw9lx-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9lvhqgj1yfgdpll1ah4lvnarn7qdw9lx-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9lvhqgj1yfgdpll1ah4lvnarn7qdw9lx-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/9lvhqgj1yfgdpll1ah4lvnarn7qdw9lx-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9lvhqgj1yfgdpll1ah4lvnarn7qdw9lx-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/github.com/jlaffaye/ftp/.travis/prepare.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -e"
/nix/store/9lvhqgj1yfgdpll1ah4lvnarn7qdw9lx-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/github.com/ncw/swift/travis_realserver.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9lvhqgj1yfgdpll1ah4lvnarn7qdw9lx-aptly-1.2.0/share/go/src/github.com/smira/aptly/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -e"
checking for references to /tmp/nix-build-aptly-1.2.0.drv-0 in /nix/store/9lvhqgj1yfgdpll1ah4lvnarn7qdw9lx-aptly-1.2.0...
/nix/store/n31dp3kjypmxvaqczp3xgwh7h71w9673-aptly-1.2.0-bin
```
