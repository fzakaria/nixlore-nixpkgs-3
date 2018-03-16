From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.7.2 -> 4.8.0
Date: Fri, 16 Mar 2018 22:31:33 +0000
Message-ID: <37200.c373862503@nixpkgs.nixlore.dev>
In-Reply-To: <37200@nixpkgs.nixlore.dev>
References: <37200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37200#issuecomment-373862503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37200&attempt_id=ca9621f6-9d7c-422c-9eab-58fe49131c77)

Attempted: mattermost

Partial log (click to expand)
```
/nix/store/1kqghm63ndggv5jzf1w5iqlfs32wp5bc-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/stretchr/testify/.travis.gogenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/1kqghm63ndggv5jzf1w5iqlfs32wp5bc-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/stretchr/testify/.travis.govet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/1kqghm63ndggv5jzf1w5iqlfs32wp5bc-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/1kqghm63ndggv5jzf1w5iqlfs32wp5bc-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/1kqghm63ndggv5jzf1w5iqlfs32wp5bc-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/1kqghm63ndggv5jzf1w5iqlfs32wp5bc-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/1kqghm63ndggv5jzf1w5iqlfs32wp5bc-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/1kqghm63ndggv5jzf1w5iqlfs32wp5bc-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash -e"
/nix/store/1kqghm63ndggv5jzf1w5iqlfs32wp5bc-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/gopkg.in/olivere/elastic.v5/run-es.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/dfq9z1f9nrv7smz56gajr819sfyb23q3-mattermost-4.8.0-bin
```
