From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.8.0 -> 4.10.0
Date: Wed, 16 May 2018 19:05:38 +0000
Message-ID: <40603.c389631204@nixpkgs.nixlore.dev>
In-Reply-To: <40603@nixpkgs.nixlore.dev>
References: <40603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40603#issuecomment-389631204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40603&attempt_id=8b033abf-48d8-4637-98f1-a2da303ff6a0)

Attempted: mattermost

Partial log (click to expand)
```
/nix/store/ngim47255l9kd18fx20gwhls9xs1fgx8-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/pelletier/go-toml/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/ngim47255l9kd18fx20gwhls9xs1fgx8-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/prometheus/procfs/ttar: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/ngim47255l9kd18fx20gwhls9xs1fgx8-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/go.uber.org/zap/check_license.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash -e"
/nix/store/ngim47255l9kd18fx20gwhls9xs1fgx8-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/ngim47255l9kd18fx20gwhls9xs1fgx8-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/ngim47255l9kd18fx20gwhls9xs1fgx8-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/gopkg.in/olivere/elastic.v5/run-es.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ngim47255l9kd18fx20gwhls9xs1fgx8-mattermost-server-4.10.0...
building '/nix/store/xnnqd5np0skqgnybyvvnjhkp163bxsin-mattermost-4.10.0.drv'...
created 6 symlinks in user environment
/nix/store/jn0g342jzvbv171kk6q0mh3qi5dkc2qj-mattermost-4.10.0
```
