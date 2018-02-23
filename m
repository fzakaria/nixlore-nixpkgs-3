From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: add build number
Date: Fri, 23 Feb 2018 21:35:13 +0000
Message-ID: <35422.c368145097@nixpkgs.nixlore.dev>
In-Reply-To: <35422@nixpkgs.nixlore.dev>
References: <35422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35422#issuecomment-368145097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35422&attempt_id=e1ea2607-fdd6-4093-9367-4fbba00578cb)

Partial log (click to expand)
```
/nix/store/8vpkr5l4yq04b4d1a8p0arminv3i3154-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/8vpkr5l4yq04b4d1a8p0arminv3i3154-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/8vpkr5l4yq04b4d1a8p0arminv3i3154-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -e"
/nix/store/8vpkr5l4yq04b4d1a8p0arminv3i3154-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/gopkg.in/olivere/elastic.v5/run-es.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/8vpkr5l4yq04b4d1a8p0arminv3i3154-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/ldap-check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/8vpkr5l4yq04b4d1a8p0arminv3i3154-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/license-check.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/8vpkr5l4yq04b4d1a8p0arminv3i3154-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/prereq-check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/8vpkr5l4yq04b4d1a8p0arminv3i3154-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/test-xprog.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/8vpkr5l4yq04b4d1a8p0arminv3i3154-mattermost-4.7.2...
/nix/store/iyyd9vdza9s1zk4nsygfgg02639x41jz-mattermost-4.7.2-bin
```
