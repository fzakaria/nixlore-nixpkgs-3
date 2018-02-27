From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kapacitor: 1.0.0 -> 1.4.0
Date: Tue, 27 Feb 2018 05:09:00 +0000
Message-ID: <35739.c368749264@nixpkgs.nixlore.dev>
In-Reply-To: <35739@nixpkgs.nixlore.dev>
References: <35739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35739#issuecomment-368749264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35739&attempt_id=a1266f10-c660-4fd3-8154-8e63d1789d67)

Partial log (click to expand)
```
/nix/store/arjrs7mg3rrbb7ipnbhsd3prjb4g5532-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/scripts/init.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/arjrs7mg3rrbb7ipnbhsd3prjb4g5532-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/gobuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/arjrs7mg3rrbb7ipnbhsd3prjb4g5532-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/examples/error_percent/load.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/arjrs7mg3rrbb7ipnbhsd3prjb4g5532-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/examples/scores/scores.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/arjrs7mg3rrbb7ipnbhsd3prjb4g5532-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/arjrs7mg3rrbb7ipnbhsd3prjb4g5532-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/list-deps: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/arjrs7mg3rrbb7ipnbhsd3prjb4g5532-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/circle-test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/arjrs7mg3rrbb7ipnbhsd3prjb4g5532-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-kapacitor-1.4.0.drv-0 in /nix/store/arjrs7mg3rrbb7ipnbhsd3prjb4g5532-kapacitor-1.4.0...
/nix/store/zc5x872jh6g02y47rfa2giw7wjypnq12-kapacitor-1.4.0-bin
```
