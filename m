From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: add build number
Date: Fri, 23 Feb 2018 21:39:43 +0000
Message-ID: <35422.c368146152@nixpkgs.nixlore.dev>
In-Reply-To: <35422@nixpkgs.nixlore.dev>
References: <35422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35422#issuecomment-368146152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35422&attempt_id=9fbec378-6027-4cb4-954d-fc0bff186467)

Partial log (click to expand)
```
/nix/store/firgdhilcmva139sfwbirl0xn3kvgsn3-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/prometheus/procfs/ttar: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/firgdhilcmva139sfwbirl0xn3kvgsn3-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/lib/pq/.travis.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/firgdhilcmva139sfwbirl0xn3kvgsn3-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/mattermost/gorp/test_all.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -e"
/nix/store/firgdhilcmva139sfwbirl0xn3kvgsn3-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/mattermost/rsc/mkapp: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/firgdhilcmva139sfwbirl0xn3kvgsn3-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/ldap-check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/firgdhilcmva139sfwbirl0xn3kvgsn3-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/test-xprog.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/firgdhilcmva139sfwbirl0xn3kvgsn3-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/prereq-check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/firgdhilcmva139sfwbirl0xn3kvgsn3-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/license-check.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-mattermost-4.7.2.drv-0 in /nix/store/firgdhilcmva139sfwbirl0xn3kvgsn3-mattermost-4.7.2...
/nix/store/1j49qi6lg524vmkd3dfsg4s7g2qlwk80-mattermost-4.7.2-bin
```
