From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] holochain-go: init at 0.1.0-alpha
Date: Sat, 07 Jul 2018 14:39:57 +0000
Message-ID: <42937.c403220238@nixpkgs.nixlore.dev>
In-Reply-To: <42937@nixpkgs.nixlore.dev>
References: <42937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42937#issuecomment-403220238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42937&attempt_id=93380a35-5b1d-4736-b875-ba53debf3fc6)

Attempted: holochain-go

Partial log (click to expand)
```
/nix/store/g03wrz55ddfsm9rg9hg66vpnb1sgnnam-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/bin/holochain.core.fromLocalFilesystem.install: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/g03wrz55ddfsm9rg9hg66vpnb1sgnnam-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/hc.sync: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/g03wrz55ddfsm9rg9hg66vpnb1sgnnam-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/sync: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/g03wrz55ddfsm9rg9hg66vpnb1sgnnam-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/bs.start: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/g03wrz55ddfsm9rg9hg66vpnb1sgnnam-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/pre.up: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/g03wrz55ddfsm9rg9hg66vpnb1sgnnam-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/syncStart: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/g03wrz55ddfsm9rg9hg66vpnb1sgnnam-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/syncCheckFiles: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/g03wrz55ddfsm9rg9hg66vpnb1sgnnam-holochain-go0.1.0-alpha/share/go/src/github.com/holochain/holochain-proto/docker/app.docker/syncedMultiNode.containers.scripts/post.up: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/g03wrz55ddfsm9rg9hg66vpnb1sgnnam-holochain-go0.1.0-alpha...
/nix/store/6hrv1a40ky7a39r3s3v6pkj9qg99ysxq-holochain-go0.1.0-alpha-bin
```
