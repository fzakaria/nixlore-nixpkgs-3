From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] holochain-go: init at 0.1.0-alpha
Date: Sat, 07 Jul 2018 14:41:39 +0000
Message-ID: <42937.c403220380@nixpkgs.nixlore.dev>
In-Reply-To: <42937@nixpkgs.nixlore.dev>
References: <42937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42937#issuecomment-403220380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42937&attempt_id=e5b6c442-4e0d-4125-b82c-954b9b46c01a)

Attempted: holochain-go

Partial log (click to expand)
```
/nix/store/lw6b4d9ap5r53xai87w871n0wgwr4y4q-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/bin/test.examples: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/lw6b4d9ap5r53xai87w871n0wgwr4y4q-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/bs.start: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/lw6b4d9ap5r53xai87w871n0wgwr4y4q-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/hc.sync: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/lw6b4d9ap5r53xai87w871n0wgwr4y4q-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/post.up: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/lw6b4d9ap5r53xai87w871n0wgwr4y4q-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/pre.up: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/lw6b4d9ap5r53xai87w871n0wgwr4y4q-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/sync: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/lw6b4d9ap5r53xai87w871n0wgwr4y4q-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/syncCheckFiles: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/lw6b4d9ap5r53xai87w871n0wgwr4y4q-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/syncStart: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/lw6b4d9ap5r53xai87w871n0wgwr4y4q-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/scriptsAccessibleByDockerfiles/entrypoint.sh.addHostUserToContainer: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/i9n2ar4n5d77d22nwmlw43dc6fzr90mn-holochain-go0.1.0-alpha-bin
```
