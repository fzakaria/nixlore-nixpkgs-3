From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mynewt-newt: 1.0.0 -> 1.3.0
Date: Wed, 28 Feb 2018 02:09:02 +0000
Message-ID: <35912.c369096221@nixpkgs.nixlore.dev>
In-Reply-To: <35912@nixpkgs.nixlore.dev>
References: <35912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35912#issuecomment-369096221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35912&attempt_id=dc327471-8d7b-4b1c-8052-45df05860f7c)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/pmf67vymq07xkk08dy2b0yyifxby9hc2-mynewt-newt-1.3.0
/nix/store/pmf67vymq07xkk08dy2b0yyifxby9hc2-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/newtmgr/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/pmf67vymq07xkk08dy2b0yyifxby9hc2-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/newtmgr/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/pmf67vymq07xkk08dy2b0yyifxby9hc2-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/newtmgr/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/pmf67vymq07xkk08dy2b0yyifxby9hc2-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/newtmgr/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/pmf67vymq07xkk08dy2b0yyifxby9hc2-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/newt/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/pmf67vymq07xkk08dy2b0yyifxby9hc2-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/newt/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/pmf67vymq07xkk08dy2b0yyifxby9hc2-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/build.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-mynewt-newt-1.3.0.drv-0 in /nix/store/pmf67vymq07xkk08dy2b0yyifxby9hc2-mynewt-newt-1.3.0...
/nix/store/cjkfm1v60ykkmnqbpwc5ikhrrghklj1n-mynewt-newt-1.3.0-bin
```
