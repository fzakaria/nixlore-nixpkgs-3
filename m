From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 154 -> 156
Date: Thu, 15 Mar 2018 04:50:29 +0000
Message-ID: <37066.c373260089@nixpkgs.nixlore.dev>
In-Reply-To: <37066@nixpkgs.nixlore.dev>
References: <37066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37066#issuecomment-373260089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37066&attempt_id=768400c2-7098-4c50-b2a9-ecaeb862d3da)

Attempted: mcelog

Partial log (click to expand)
```
/nix/store/3zc741ihwv728148wk2m7a61hj9rrp5c-mcelog-156/etc/mcelog/bus-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/3zc741ihwv728148wk2m7a61hj9rrp5c-mcelog-156/etc/mcelog/page-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/3zc741ihwv728148wk2m7a61hj9rrp5c-mcelog-156/etc/mcelog/iomca-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/3zc741ihwv728148wk2m7a61hj9rrp5c-mcelog-156/etc/mcelog/socket-memory-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/3zc741ihwv728148wk2m7a61hj9rrp5c-mcelog-156/etc/mcelog/dimm-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/3zc741ihwv728148wk2m7a61hj9rrp5c-mcelog-156/etc/mcelog/unknown-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/3zc741ihwv728148wk2m7a61hj9rrp5c-mcelog-156/etc/mcelog/cache-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-mcelog-156.drv-0 in /nix/store/3zc741ihwv728148wk2m7a61hj9rrp5c-mcelog-156...
moving /nix/store/3zc741ihwv728148wk2m7a61hj9rrp5c-mcelog-156/sbin/* to /nix/store/3zc741ihwv728148wk2m7a61hj9rrp5c-mcelog-156/bin
/nix/store/3zc741ihwv728148wk2m7a61hj9rrp5c-mcelog-156
```
