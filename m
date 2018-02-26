From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.0.6
Date: Mon, 26 Feb 2018 02:14:31 +0000
Message-ID: <35602.c368370825@nixpkgs.nixlore.dev>
In-Reply-To: <35602@nixpkgs.nixlore.dev>
References: <35602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35602#issuecomment-368370825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35602&attempt_id=5e4fc76b-0a6c-42a1-aaca-4c064d08025e)

Partial log (click to expand)
```
/nix/store/fg2166g06nwjhgm4mwxyhl39f970d2kj-consul-1.0.6/share/go/src/github.com/hashicorp/consul/scripts/dist_build.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/fg2166g06nwjhgm4mwxyhl39f970d2kj-consul-1.0.6/share/go/src/github.com/hashicorp/consul/scripts/ui_build.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/fg2166g06nwjhgm4mwxyhl39f970d2kj-consul-1.0.6/share/go/src/github.com/hashicorp/consul/scripts/ui.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/fg2166g06nwjhgm4mwxyhl39f970d2kj-consul-1.0.6/share/go/src/github.com/hashicorp/consul/scripts/build.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/fg2166g06nwjhgm4mwxyhl39f970d2kj-consul-1.0.6/share/go/src/github.com/hashicorp/consul/scripts/dist.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/fg2166g06nwjhgm4mwxyhl39f970d2kj-consul-1.0.6/share/go/src/github.com/hashicorp/consul/scripts/vagrant-linux-priv-go.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/fg2166g06nwjhgm4mwxyhl39f970d2kj-consul-1.0.6/share/go/src/github.com/hashicorp/consul/scripts/fixup_times.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/fg2166g06nwjhgm4mwxyhl39f970d2kj-consul-1.0.6/share/go/src/github.com/hashicorp/consul/website/scripts/deploy.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-consul-1.0.6.drv-0 in /nix/store/fg2166g06nwjhgm4mwxyhl39f970d2kj-consul-1.0.6...
/nix/store/xf97nh84m71qq46s1mqgra1gspszfamb-consul-1.0.6-bin
```
