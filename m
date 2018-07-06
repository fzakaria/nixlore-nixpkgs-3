From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] holochain-go: init at 0.1.0-alpha
Date: Fri, 06 Jul 2018 09:43:56 +0000
Message-ID: <42937.c402985093@nixpkgs.nixlore.dev>
In-Reply-To: <42937@nixpkgs.nixlore.dev>
References: <42937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42937#issuecomment-402985093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42937&attempt_id=239d1c14-987f-4fcf-9317-d87918a8dd6c)

Attempted: holochain-go

Partial log (click to expand)
```
/nix/store/49h8dn5qlrxgcwkaxkkq1971b9334abx-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/bin/test.examples: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/49h8dn5qlrxgcwkaxkkq1971b9334abx-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/bs.start: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/49h8dn5qlrxgcwkaxkkq1971b9334abx-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/hc.sync: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/49h8dn5qlrxgcwkaxkkq1971b9334abx-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/post.up: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/49h8dn5qlrxgcwkaxkkq1971b9334abx-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/pre.up: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/49h8dn5qlrxgcwkaxkkq1971b9334abx-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/sync: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/49h8dn5qlrxgcwkaxkkq1971b9334abx-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/syncCheckFiles: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/49h8dn5qlrxgcwkaxkkq1971b9334abx-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/syncStart: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/49h8dn5qlrxgcwkaxkkq1971b9334abx-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/scriptsAccessibleByDockerfiles/entrypoint.sh.addHostUserToContainer: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/fjwzxxr4cb9yy7x9qb1a2cjp396bicys-holochain-go0.1.0-alpha-bin
```
