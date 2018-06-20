From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.10.0 -> 5.0.0
Date: Wed, 20 Jun 2018 19:23:18 +0000
Message-ID: <42306.c398866878@nixpkgs.nixlore.dev>
In-Reply-To: <42306@nixpkgs.nixlore.dev>
References: <42306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42306#issuecomment-398866878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42306&attempt_id=24eaa541-7346-4844-a7a4-12106a6a9289)

Attempted: mattermost

Partial log (click to expand)
```
/nix/store/3cpig5184cwz7szjfj1j8l9x2x9jdild-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/pelletier/go-toml/fuzz.sh: interpreter directive changed from " /bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/3cpig5184cwz7szjfj1j8l9x2x9jdild-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/pelletier/go-toml/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
/nix/store/3cpig5184cwz7szjfj1j8l9x2x9jdild-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/prometheus/procfs/ttar: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
/nix/store/3cpig5184cwz7szjfj1j8l9x2x9jdild-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/go.uber.org/zap/check_license.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash -e"
/nix/store/3cpig5184cwz7szjfj1j8l9x2x9jdild-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
/nix/store/3cpig5184cwz7szjfj1j8l9x2x9jdild-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/3cpig5184cwz7szjfj1j8l9x2x9jdild-mattermost-server-5.0.0...
building '/nix/store/3i6vajp0ipmq2j0j0h8anmryd6bf4jsw-mattermost-5.0.0.drv'...
created 6 symlinks in user environment
/nix/store/7jq4cij9flsmamijbxc9x81k0i3bhm3b-mattermost-5.0.0
```
