From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.7.0 -> 4.7.2
Date: Fri, 23 Feb 2018 15:40:10 +0000
Message-ID: <35399.c368044399@nixpkgs.nixlore.dev>
In-Reply-To: <35399@nixpkgs.nixlore.dev>
References: <35399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35399#issuecomment-368044399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35399&attempt_id=c22fc0e7-dd2a-433e-b286-da8de95c7f45)

Partial log (click to expand)
```
/nix/store/ajaa6zbgxnzd96x6zakxyfgcwl5h3774-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/ajaa6zbgxnzd96x6zakxyfgcwl5h3774-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/ajaa6zbgxnzd96x6zakxyfgcwl5h3774-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -e"
/nix/store/ajaa6zbgxnzd96x6zakxyfgcwl5h3774-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/vendor/gopkg.in/olivere/elastic.v5/run-es.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/ajaa6zbgxnzd96x6zakxyfgcwl5h3774-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/ldap-check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/ajaa6zbgxnzd96x6zakxyfgcwl5h3774-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/license-check.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/ajaa6zbgxnzd96x6zakxyfgcwl5h3774-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/prereq-check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/ajaa6zbgxnzd96x6zakxyfgcwl5h3774-mattermost-4.7.2/share/go/src/github.com/mattermost/mattermost-server/scripts/test-xprog.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/ajaa6zbgxnzd96x6zakxyfgcwl5h3774-mattermost-4.7.2...
/nix/store/50ap4g6aq6p9adm7q58qmm0p9amq88ib-mattermost-4.7.2-bin
```
