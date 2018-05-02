From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.8.0 -> 4.9.1
Date: Wed, 02 May 2018 18:42:05 +0000
Message-ID: <39876.c386079691@nixpkgs.nixlore.dev>
In-Reply-To: <39876@nixpkgs.nixlore.dev>
References: <39876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39876#issuecomment-386079691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39876&attempt_id=8e41ae3f-f2e3-44ed-8608-f11540a87b82)

Attempted: mattermost

Partial log (click to expand)
```
/nix/store/0lc2dsbwwyvlicxs2h69c9nry4v7wifv-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/stretchr/testify/.travis.govet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/0lc2dsbwwyvlicxs2h69c9nry4v7wifv-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/stretchr/testify/.travis.gogenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/0lc2dsbwwyvlicxs2h69c9nry4v7wifv-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/stretchr/testify/.travis.gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/0lc2dsbwwyvlicxs2h69c9nry4v7wifv-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/olivere/elastic/run-es.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/0lc2dsbwwyvlicxs2h69c9nry4v7wifv-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/scripts/test-xprog.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/0lc2dsbwwyvlicxs2h69c9nry4v7wifv-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/scripts/prereq-check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/0lc2dsbwwyvlicxs2h69c9nry4v7wifv-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/scripts/license-check.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/0lc2dsbwwyvlicxs2h69c9nry4v7wifv-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/scripts/ldap-check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/0lc2dsbwwyvlicxs2h69c9nry4v7wifv-mattermost-4.9.1...
/nix/store/cjfhbsd9ff814637x66zciawvssdsa6x-mattermost-4.9.1-bin
```
