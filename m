From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.8.0 -> 4.10.0
Date: Wed, 16 May 2018 19:05:20 +0000
Message-ID: <40603.c389631121@nixpkgs.nixlore.dev>
In-Reply-To: <40603@nixpkgs.nixlore.dev>
References: <40603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40603#issuecomment-389631121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40603&attempt_id=86d00f1f-617b-4a0a-a7ee-0d159095e77f)

Attempted: mattermost

Partial log (click to expand)
```
/nix/store/0m3gp218hpvsgz9ynjs5gyb7iqrikmgs-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/pelletier/go-toml/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/0m3gp218hpvsgz9ynjs5gyb7iqrikmgs-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/pelletier/go-toml/fuzz.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/0m3gp218hpvsgz9ynjs5gyb7iqrikmgs-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/lib/pq/.travis.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/0m3gp218hpvsgz9ynjs5gyb7iqrikmgs-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/mattermost/gorp/test_all.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -e"
/nix/store/0m3gp218hpvsgz9ynjs5gyb7iqrikmgs-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/0m3gp218hpvsgz9ynjs5gyb7iqrikmgs-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/0m3gp218hpvsgz9ynjs5gyb7iqrikmgs-mattermost-server-4.10.0...
building '/nix/store/qgaicyy244fm9np0dqa9azd8x21i2h30-mattermost-4.10.0.drv'...
created 6 symlinks in user environment
/nix/store/mhz9rlmiarn0hs9r6q2kcpi11afn1ggb-mattermost-4.10.0
```
