From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mynewt-newt: 1.0.0 -> 1.3.0
Date: Wed, 28 Feb 2018 07:23:58 +0000
Message-ID: <35912.c369145249@nixpkgs.nixlore.dev>
In-Reply-To: <35912@nixpkgs.nixlore.dev>
References: <35912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35912#issuecomment-369145249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35912&attempt_id=39e10a1f-4e36-45f2-b87b-91fc0d688c19)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/sjpx3651agk83m0rbqx2k2n7bs815hm0-mynewt-newt-1.3.0
/nix/store/sjpx3651agk83m0rbqx2k2n7bs815hm0-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/build.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/sh"
/nix/store/sjpx3651agk83m0rbqx2k2n7bs815hm0-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/newt/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/sjpx3651agk83m0rbqx2k2n7bs815hm0-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/newt/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/sjpx3651agk83m0rbqx2k2n7bs815hm0-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/newtmgr/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/sjpx3651agk83m0rbqx2k2n7bs815hm0-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/newtmgr/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/sjpx3651agk83m0rbqx2k2n7bs815hm0-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/newtmgr/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/sjpx3651agk83m0rbqx2k2n7bs815hm0-mynewt-newt-1.3.0/share/go/src/mynewt.apache.org/newt/newtmgr/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/sjpx3651agk83m0rbqx2k2n7bs815hm0-mynewt-newt-1.3.0...
/nix/store/8dd7lg3na4f23r3ibghrb327gzkybyi5-mynewt-newt-1.3.0-bin
```
