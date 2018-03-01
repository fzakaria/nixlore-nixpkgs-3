From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 4.6.3 -> 5.0.0
Date: Thu, 01 Mar 2018 16:59:36 +0000
Message-ID: <36175.c369658565@nixpkgs.nixlore.dev>
In-Reply-To: <36175@nixpkgs.nixlore.dev>
References: <36175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36175#issuecomment-369658565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36175&attempt_id=d95e27a8-057f-457b-8730-fcc01b19c511)

Partial log (click to expand)
```
/nix/store/xfw49a70jpc0j8kib0ipawqg9ja9bb2w-grafana-5.0.0/share/go/src/github.com/grafana/grafana/scripts/benchmarks/ab/ab_test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xfw49a70jpc0j8kib0ipawqg9ja9bb2w-grafana-5.0.0/share/go/src/github.com/grafana/grafana/packaging/publish/publish_testing.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xfw49a70jpc0j8kib0ipawqg9ja9bb2w-grafana-5.0.0/share/go/src/github.com/grafana/grafana/packaging/publish/publish_both.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xfw49a70jpc0j8kib0ipawqg9ja9bb2w-grafana-5.0.0/share/go/src/github.com/grafana/grafana/packaging/deb/init.d/grafana-server: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xfw49a70jpc0j8kib0ipawqg9ja9bb2w-grafana-5.0.0/share/go/src/github.com/grafana/grafana/packaging/deb/control/postinst: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/xfw49a70jpc0j8kib0ipawqg9ja9bb2w-grafana-5.0.0/share/go/src/github.com/grafana/grafana/packaging/rpm/init.d/grafana-server: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xfw49a70jpc0j8kib0ipawqg9ja9bb2w-grafana-5.0.0/share/go/src/github.com/grafana/grafana/packaging/rpm/control/postinst: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/xfw49a70jpc0j8kib0ipawqg9ja9bb2w-grafana-5.0.0/share/go/src/github.com/grafana/grafana/packaging/rpm/control/posttrans: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/xfw49a70jpc0j8kib0ipawqg9ja9bb2w-grafana-5.0.0/share/go/src/github.com/grafana/grafana/packaging/mac/bin/grafana: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-grafana-5.0.0.drv-0 in /nix/store/xfw49a70jpc0j8kib0ipawqg9ja9bb2w-grafana-5.0.0...
```
