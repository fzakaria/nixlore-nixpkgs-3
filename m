From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.7.0 -> 4.7.2
Date: Fri, 23 Feb 2018 15:38:28 +0000
Message-ID: <35399.c368043798@nixpkgs.nixlore.dev>
In-Reply-To: <35399@nixpkgs.nixlore.dev>
References: <35399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35399#issuecomment-368043798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35399&attempt_id=c46f1dd0-b1ec-4d8e-95e7-0a51f0aec681)

Partial log (click to expand)
```
/nix/store/2i5p0nswglhk5b2mjg7n9lqmcr988xj7-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/prometheus/procfs/ttar: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/2i5p0nswglhk5b2mjg7n9lqmcr988xj7-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/lib/pq/.travis.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/2i5p0nswglhk5b2mjg7n9lqmcr988xj7-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/mattermost/gorp/test_all.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -e"
/nix/store/2i5p0nswglhk5b2mjg7n9lqmcr988xj7-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/mattermost/rsc/mkapp: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/2i5p0nswglhk5b2mjg7n9lqmcr988xj7-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/ldap-check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/2i5p0nswglhk5b2mjg7n9lqmcr988xj7-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/test-xprog.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/2i5p0nswglhk5b2mjg7n9lqmcr988xj7-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/prereq-check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/2i5p0nswglhk5b2mjg7n9lqmcr988xj7-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/license-check.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-mattermost-4.7.2.drv-0 in /nix/store/2i5p0nswglhk5b2mjg7n9lqmcr988xj7-mattermost-4.7.2...
/nix/store/8r79a9fi23pw94y0hdj8r6imbhgr4ga4-mattermost-4.7.2-bin
```
