From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 153 -> 154
Date: Tue, 27 Feb 2018 15:25:26 +0000
Message-ID: <35873.c368915178@nixpkgs.nixlore.dev>
In-Reply-To: <35873@nixpkgs.nixlore.dev>
References: <35873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35873#issuecomment-368915178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35873&attempt_id=0bf1d2e1-c4d4-4bd8-8ddd-e9f6cb0082fa)

Partial log (click to expand)
```
/nix/store/17fxzl242z1bjng82m4aqlbsjhdnxjb0-mcelog-154/etc/mcelog/iomca-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/17fxzl242z1bjng82m4aqlbsjhdnxjb0-mcelog-154/etc/mcelog/dimm-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/17fxzl242z1bjng82m4aqlbsjhdnxjb0-mcelog-154/etc/mcelog/cache-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/17fxzl242z1bjng82m4aqlbsjhdnxjb0-mcelog-154/etc/mcelog/unknown-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/17fxzl242z1bjng82m4aqlbsjhdnxjb0-mcelog-154/etc/mcelog/bus-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/17fxzl242z1bjng82m4aqlbsjhdnxjb0-mcelog-154/etc/mcelog/page-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/17fxzl242z1bjng82m4aqlbsjhdnxjb0-mcelog-154/etc/mcelog/socket-memory-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-mcelog-154.drv-0 in /nix/store/17fxzl242z1bjng82m4aqlbsjhdnxjb0-mcelog-154...
moving /nix/store/17fxzl242z1bjng82m4aqlbsjhdnxjb0-mcelog-154/sbin/* to /nix/store/17fxzl242z1bjng82m4aqlbsjhdnxjb0-mcelog-154/bin
/nix/store/17fxzl242z1bjng82m4aqlbsjhdnxjb0-mcelog-154
```
