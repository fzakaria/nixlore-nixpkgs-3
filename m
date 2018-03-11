From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauge: 0.9.6 -> 0.9.7
Date: Sun, 11 Mar 2018 17:24:00 +0000
Message-ID: <36805.c372132504@nixpkgs.nixlore.dev>
In-Reply-To: <36805@nixpkgs.nixlore.dev>
References: <36805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36805#issuecomment-372132504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36805&attempt_id=71c9db90-0f01-4b25-a08d-73f2efb1513f)

Attempted: gauge

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/hrvaxlcdbzpcwky7bb2p38zfkzpg3rhp-gauge-0.9.7
/nix/store/hrvaxlcdbzpcwky7bb2p38zfkzpg3rhp-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/build/mkdeb.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/hrvaxlcdbzpcwky7bb2p38zfkzpg3rhp-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/build/mkrpm.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/hrvaxlcdbzpcwky7bb2p38zfkzpg3rhp-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/build/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/hrvaxlcdbzpcwky7bb2p38zfkzpg3rhp-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/build/publish_nightly_to_bintray.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/hrvaxlcdbzpcwky7bb2p38zfkzpg3rhp-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/hrvaxlcdbzpcwky7bb2p38zfkzpg3rhp-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/hrvaxlcdbzpcwky7bb2p38zfkzpg3rhp-gauge-0.9.7...
/nix/store/yyj74bfb0xkn6141lp77yn7dh2jwjpd4-gauge-0.9.7-bin
```
